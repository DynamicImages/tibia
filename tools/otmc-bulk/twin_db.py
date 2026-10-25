"""Twin DB helper (persistent pymysql via prover-pylibs; never /tmp).

Usage:
  twin_db.py create_knights   # accounts 900001/900002, players TrialKnight(33)/TrialKnight2(34)
                               # at room tiles, level 100, giant swords, as in the trial proof
  twin_db.py delete_trials    # remove trial accounts/players/items/online rows
  twin_db.py status           # accounts/players/online counts + trial rows left
"""
import re, sys
sys.path.insert(0, '/home/hatch/workspace/projects/tibia-server/tools/prover-pylibs')
import pymysql

def conn():
    cfg = open('/home/hatch/workspace/projects/tibia-server/mateuzkl-86/config.lua').read()
    def g(k):
        m = re.search(rf'{k}\s*=\s*"([^"]*)"', cfg)
        return m.group(1) if m else None
    return pymysql.connect(unix_socket=g('mysqlSock'), user=g('mysqlUser'),
                           password=g('mysqlPass'), database=g('mysqlDatabase'))

def create_knights():
    import hashlib
    c = conn(); cur = c.cursor()
    cur.execute("SELECT id FROM accounts WHERE id IN (900001, 900002)")
    if cur.fetchall():
        print('trial accounts already exist; delete first'); return
    cur.execute("SELECT * FROM accounts WHERE id = 2")
    cols = [d[0] for d in cur.description]
    row = cur.fetchone()
    base = dict(zip(cols, row))
    for aid, name in ((900001, 'trialknight'), (900002, 'trialknight2')):
        d = dict(base)
        d['id'] = aid
        d['name'] = name
        d['password'] = hashlib.sha1(name.encode()).hexdigest()
        keys = ','.join(d.keys())
        vals = ','.join(['%s'] * len(d))
        cur.execute(f"INSERT INTO accounts ({keys}) VALUES ({vals})", list(d.values()))
    cur.execute("SELECT * FROM players WHERE name = 'KitKnight'")
    cols = [d[0] for d in cur.description]
    row = cur.fetchone()
    if row is None:
        cur.execute("SELECT * FROM players WHERE name != 'GmTester' LIMIT 1")
        cols = [d[0] for d in cur.description]
        row = cur.fetchone()
    base = dict(zip(cols, row))
    for pid, name, pos in ((33, 'TrialKnight', (32097, 32205, 8)),
                           (34, 'TrialKnight2', (32096, 32206, 8))):
        d = dict(base)
        d['id'] = pid
        d['name'] = name
        d['account_id'] = 900001 if pid == 33 else 900002
        d['level'] = 100
        d['health'] = 100000
        d['healthmax'] = 100000
        d['mana'] = 2000
        d['manamax'] = 2000
        d['skill_sword'] = 100
        d['skill_shielding'] = 100
        d['cap'] = 100000
        d['experience'] = 16000000
        d['town_id'] = 2
        d['posx'], d['posy'], d['posz'] = pos
        keys = ','.join(d.keys())
        vals = ','.join(['%s'] * len(d))
        cur.execute(f"INSERT INTO players ({keys}) VALUES ({vals})", list(d.values()))
        cur.execute("INSERT INTO player_items (player_id, pid, sid, itemtype, count, attributes) "
                    "VALUES (%s, 5, 104, 3281, 1, '')", (pid,))
    c.commit()
    print('knights created: TrialKnight(33), TrialKnight2(34), giant swords equipped')

def delete_trials():
    c = conn(); cur = c.cursor()
    total = 0
    for tbl in ('player_items', 'player_depotitems', 'player_inboxitems', 'players_online'):
        try:
            cur.execute(f"DELETE FROM {tbl} WHERE player_id IN (SELECT id FROM players WHERE account_id IN (900001, 900002))")
            print(tbl, 'deleted:', cur.rowcount); total += cur.rowcount
        except Exception as e:
            print(tbl, 'skip:', type(e).__name__)
    cur.execute("DELETE FROM players WHERE account_id IN (900001, 900002)")
    print('players deleted:', cur.rowcount)
    cur.execute("DELETE FROM accounts WHERE id IN (900001, 900002)")
    print('accounts deleted:', cur.rowcount)
    c.commit()

def create_knights2():
    """Fresh pair (no ghost history): accounts 900003/900004, players
    TrialKnight3(35)/TrialKnight4(36), same stats/swords as knights."""
    import hashlib
    c = conn(); cur = c.cursor()
    cur.execute("SELECT id FROM accounts WHERE id IN (900003, 900004)")
    if cur.fetchall():
        print('trial accounts 900003/900004 already exist; delete first'); return
    cur.execute("SELECT * FROM accounts WHERE id = 2")
    cols = [d[0] for d in cur.description]
    row = cur.fetchone()
    base = dict(zip(cols, row))
    for aid, name in ((900003, 'trialknight3'), (900004, 'trialknight4')):
        d = dict(base)
        d['id'] = aid
        d['name'] = name
        d['password'] = hashlib.sha1(name.encode()).hexdigest()
        keys = ','.join(d.keys())
        vals = ','.join(['%s'] * len(d))
        cur.execute(f"INSERT INTO accounts ({keys}) VALUES ({vals})", list(d.values()))
    cur.execute("SELECT * FROM players WHERE name = 'KitKnight'")
    cols = [d[0] for d in cur.description]
    row = cur.fetchone()
    if row is None:
        cur.execute("SELECT * FROM players WHERE name != 'GmTester' LIMIT 1")
        cols = [d[0] for d in cur.description]
        row = cur.fetchone()
    base = dict(zip(cols, row))
    for pid, name, pos in ((35, 'TrialKnight3', (32096, 32205, 8)),
                           (36, 'TrialKnight4', (32098, 32206, 8))):
        d = dict(base)
        d['id'] = pid
        d['name'] = name
        d['account_id'] = 900003 if pid == 35 else 900004
        d['level'] = 100
        d['health'] = 100000
        d['healthmax'] = 100000
        d['mana'] = 2000
        d['manamax'] = 2000
        d['skill_sword'] = 100
        d['skill_shielding'] = 100
        d['cap'] = 100000
        d['experience'] = 16000000
        d['town_id'] = 2
        d['posx'], d['posy'], d['posz'] = pos
        keys = ','.join(d.keys())
        vals = ','.join(['%s'] * len(d))
        cur.execute(f"INSERT INTO players ({keys}) VALUES ({vals})", list(d.values()))
        cur.execute("INSERT INTO player_items (player_id, pid, sid, itemtype, count, attributes) "
                    "VALUES (%s, 5, 104, 3281, 1, '')", (pid,))
    c.commit()
    print('knights2 created: TrialKnight3(35), TrialKnight4(36), giant swords equipped')

def delete_trials2():
    c = conn(); cur = c.cursor()
    for tbl in ('players_online',):
        cur.execute(f"DELETE FROM {tbl} WHERE player_id IN (35, 36)")
        print(tbl, 'deleted:', cur.rowcount)
    cur.execute("DELETE FROM player_items WHERE player_id IN (35, 36)")
    print('player_items deleted:', cur.rowcount)
    cur.execute("DELETE FROM players WHERE id IN (35, 36)")
    print('players deleted:', cur.rowcount)
    cur.execute("DELETE FROM accounts WHERE id IN (900003, 900004)")
    print('accounts deleted:', cur.rowcount)
    c.commit()

def create_knights3():
    """Fresh pair (no ghost history): accounts 900005/900006, players
    TrialKnight5(35)/TrialKnight6(36), same stats/swords as knights."""
    import hashlib
    c = conn(); cur = c.cursor()
    cur.execute("SELECT id FROM accounts WHERE id IN (900005, 900006)")
    if cur.fetchall():
        print('trial accounts 900005/900006 already exist; delete first'); return
    cur.execute("SELECT * FROM accounts WHERE id = 2")
    cols = [d[0] for d in cur.description]
    row = cur.fetchone()
    base = dict(zip(cols, row))
    for aid, name in ((900005, 'trialknight5'), (900006, 'trialknight6')):
        d = dict(base)
        d['id'] = aid
        d['name'] = name
        d['password'] = hashlib.sha1(name.encode()).hexdigest()
        keys = ','.join(d.keys())
        vals = ','.join(['%s'] * len(d))
        cur.execute(f"INSERT INTO accounts ({keys}) VALUES ({vals})", list(d.values()))
    cur.execute("SELECT * FROM players WHERE name = 'KitKnight'")
    cols = [d[0] for d in cur.description]
    row = cur.fetchone()
    if row is None:
        cur.execute("SELECT * FROM players WHERE name != 'GmTester' LIMIT 1")
        cols = [d[0] for d in cur.description]
        row = cur.fetchone()
    base = dict(zip(cols, row))
    for pid, name, pos in ((37, 'TrialKnight5', (32096, 32205, 8)),
                           (38, 'TrialKnight6', (32098, 32206, 8))):
        d = dict(base)
        d['id'] = pid
        d['name'] = name
        d['account_id'] = 900005 if pid == 37 else 900006
        d['level'] = 100
        d['health'] = 100000
        d['healthmax'] = 100000
        d['mana'] = 2000
        d['manamax'] = 2000
        d['skill_sword'] = 100
        d['skill_shielding'] = 100
        d['cap'] = 100000
        d['experience'] = 16000000
        d['town_id'] = 2
        d['posx'], d['posy'], d['posz'] = pos
        keys = ','.join(d.keys())
        vals = ','.join(['%s'] * len(d))
        cur.execute(f"INSERT INTO players ({keys}) VALUES ({vals})", list(d.values()))
        cur.execute("INSERT INTO player_items (player_id, pid, sid, itemtype, count, attributes) "
                    "VALUES (%s, 5, 104, 3281, 1, '')", (pid,))
    c.commit()
    print('knights2 created: TrialKnight5(35), TrialKnight6(36), giant swords equipped')

def delete_trials3():
    c = conn(); cur = c.cursor()
    for tbl in ('players_online',):
        cur.execute(f"DELETE FROM {tbl} WHERE player_id IN (37, 36)")
        print(tbl, 'deleted:', cur.rowcount)
    cur.execute("DELETE FROM player_items WHERE player_id IN (37, 36)")
    print('player_items deleted:', cur.rowcount)
    cur.execute("DELETE FROM players WHERE id IN (37, 36)")
    print('players deleted:', cur.rowcount)
    cur.execute("DELETE FROM accounts WHERE id IN (900005, 900006)")
    print('accounts deleted:', cur.rowcount)
    c.commit()


def status():
    c = conn(); cur = c.cursor()
    for q in ("SELECT COUNT(*) FROM accounts", "SELECT COUNT(*) FROM players",
              "SELECT COUNT(*) FROM players_online",
              "SELECT COUNT(*) FROM accounts WHERE id IN (900001, 900002)",
              "SELECT COUNT(*) FROM players WHERE account_id IN (900001, 900002)"):
        cur.execute(q)
        print(q.split('FROM ')[1], '->', cur.fetchone()[0])

def set_position():
    """set_position NAME X Y Z — move an offline player's saved position
    (used to land trial knights on free room tiles when their saved tile
    is occupied by a summoned/wandered monster)."""
    name, x, y, z = sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
    c = conn(); cur = c.cursor()
    cur.execute("UPDATE players SET posx=%s, posy=%s, posz=%s WHERE name=%s", (x, y, z, name))
    print(name, '->', (x, y, z), 'rows:', cur.rowcount)
    c.commit()

if __name__ == '__main__':
    {'create_knights': create_knights, 'delete_trials': delete_trials, 'status': status,
     'set_position': set_position, 'create_knights2': create_knights2,
     'delete_trials2': delete_trials2, 'create_knights3': create_knights3,
     'delete_trials3': delete_trials3}[sys.argv[1]]()
