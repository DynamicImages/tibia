let MapSize = 602;
let MapMinX = 31572;
let MapMaxX = 34144;
let MapMinY = 30860;
let MapMaxY = 33234;

let CurrentZ = 7;
let PreviousK = 1.0;

let MapWidth = MapMaxX - MapMinX + 1;
let MapHeight = MapMaxY - MapMinY + 1;
let MapPositionLeftTop = [MapMinX, MapMinY];
let MapPositionRightBottom = [MapMinX + MapWidth, MapMinY + MapHeight];

let D3MapElement = null;
let D3Zoom = null;
let D3AxesSVG = null;
let D3AxisXScale = null;
let D3AxisX = null;
let D3AxisXG = null;
let D3AxisXGrid = null;
let D3AxisXGridG = null;
let D3AxisYScale = null;
let D3AxisY = null;
let D3AxisYG = null;
let D3AxisYGrid = null;
let D3AxisYGridG = null;

let MapTilesCache = {};
let CreatureIndex = [];
let CreatureDetailsCache = {};
let SelectedCreature = null;
let SelectedCreatureData = null;
let SelectedCreatureSlug = "";
let SelectedSpotId = "";
let TaggedCreatureSlugs = [];
let CreatureIndexLoaded = false;
let CreatureIndexError = "";
let CreatureIndexNotice = "";
let CreatureIndexSearchOnly = false;
let CreatureResultsLoading = false;
let SelectedCreatureRequestToken = 0;
let FloorSpotsCache = {};
let CurrentFloorSpots = [];
let CurrentFloorSpotsLoading = false;
let CurrentFloorSpotsError = "";
let FloorSpotsRequestToken = 0;
let DeathsCache = {};
let RecentDeaths = [];
let RecentDeathGroups = [];
let RecentDeathGroupMap = {};
let RecentDeathsLoading = false;
let ActiveDeathGroupKey = "";

const OverviewSpawnMarkerMinZoom = 2.0;

function escapeHtml(value){
	return String(value || "")
		.replace(/&/g, "&amp;")
		.replace(/</g, "&lt;")
		.replace(/>/g, "&gt;")
		.replace(/"/g, "&quot;")
		.replace(/'/g, "&#39;");
}

function formatNumber(value){
	return Math.max(0, Math.trunc(Number(value) || 0)).toLocaleString("en-US");
}

function formatFloorShort(z){
	return `F${Math.max(0, Math.trunc(Number(z) || 0))}`;
}

function formatCoordinates(x, y, z){
	return `${Math.trunc(Number(x) || 0)} / ${Math.trunc(Number(y) || 0)} / ${String(Math.max(0, Math.trunc(Number(z) || 0))).padStart(3, "0")}`;
}

function getSearchQuery(){
	return $.trim($("#minimap-creature-search").val() || "").toLowerCase();
}

function hasTaggedCreatures(){
	return TaggedCreatureSlugs.length > 0;
}

function isCreatureTagged(slug){
	return TaggedCreatureSlugs.includes(String(slug || ""));
}

function getCurrentFloorLabel(){
	return formatFloorShort(CurrentZ);
}

function isSpawnOverlayEnabled(){
	return $("#toggle-visibility-spawns").is(":checked");
}

function hasFocusedSpawnOverlay(){
	return hasTaggedCreatures();
}

function shouldRenderOverviewSpawnMarkers(){
	return hasFocusedSpawnOverlay() || PreviousK >= OverviewSpawnMarkerMinZoom;
}

function getCurrentFloorCacheKey(){
	const floor = Math.max(0, Math.min(15, Math.trunc(Number(CurrentZ) || 0)));
	return `${floor}`;
}

function resetCurrentFloorSpotsFromCache(){
	const cacheKey = getCurrentFloorCacheKey();
	CurrentFloorSpots = FloorSpotsCache[cacheKey] || [];
	CurrentFloorSpotsLoading = false;
	CurrentFloorSpotsError = "";
	FloorSpotsRequestToken++;
}

function LoadCurrentFloorSpotsForOverlay(){
	if(!isSpawnOverlayEnabled()){
		return $.Deferred().resolve().promise();
	}
	if(!shouldRenderOverviewSpawnMarkers()){
		resetCurrentFloorSpotsFromCache();
		RenderSelectedCreaturePanel();
		RenderSelectedCreatureOverlay();
		UpdateWorkspaceLabels();
		return $.Deferred().resolve().promise();
	}
	const cacheKey = getCurrentFloorCacheKey();
	if(FloorSpotsCache[cacheKey]){
		CurrentFloorSpots = FloorSpotsCache[cacheKey];
		CurrentFloorSpotsLoading = false;
		CurrentFloorSpotsError = "";
		if(!SelectedCreature){
			RenderSelectedCreaturePanel();
			UpdateWorkspaceLabels();
		}
		return $.Deferred().resolve().promise();
	}
	if(CurrentFloorSpotsLoading){
		return $.Deferred().resolve().promise();
	}
	return LoadCurrentFloorSpots();
}

function getActiveOverlaySlugSet(){
	if(hasTaggedCreatures()){
		return new Set(TaggedCreatureSlugs);
	}
	const query = getSearchQuery();
	if(!query){
		return null;
	}
	return new Set(getCreatureSearchResults().results.map((creature) => String(creature.slug || "")));
}

function getViewportBounds(padding = 0){
	const left = Math.min(MapPositionLeftTop[0], MapPositionRightBottom[0]) - padding;
	const right = Math.max(MapPositionLeftTop[0], MapPositionRightBottom[0]) + padding;
	const top = Math.min(MapPositionLeftTop[1], MapPositionRightBottom[1]) - padding;
	const bottom = Math.max(MapPositionLeftTop[1], MapPositionRightBottom[1]) + padding;
	return {left, right, top, bottom};
}

function isPointVisibleInViewport(x, y, padding = 48){
	const bounds = getViewportBounds(padding);
	const mapX = Math.trunc(Number(x) || 0);
	const mapY = Math.trunc(Number(y) || 0);
	return mapX >= bounds.left && mapX <= bounds.right && mapY >= bounds.top && mapY <= bounds.bottom;
}

function isBoundsVisibleInViewport(minX, maxX, minY, maxY, padding = 64){
	const bounds = getViewportBounds(padding);
	const left = Math.trunc(Number(minX) || 0);
	const right = Math.trunc(Number(maxX) || 0);
	const top = Math.trunc(Number(minY) || 0);
	const bottom = Math.trunc(Number(maxY) || 0);
	return right >= bounds.left && left <= bounds.right && bottom >= bounds.top && top <= bounds.bottom;
}

function getViewportMapPadding(screenPixels = 96){
	return Math.max(8, Math.ceil(Math.max(0, Number(screenPixels) || 0) / Math.max(PreviousK, 0.4)));
}

function formatRelativeTime(timestamp){
	const unix = Math.max(0, Math.trunc(Number(timestamp) || 0));
	if(!unix){
		return "Unknown time";
	}
	const deltaSeconds = unix - Math.floor(Date.now() / 1000);
	const formatter = new Intl.RelativeTimeFormat("en", {numeric: "auto"});
	const units = [
		{limit: 60, value: 1, unit: "second"},
		{limit: 3600, value: 60, unit: "minute"},
		{limit: 86400, value: 3600, unit: "hour"},
		{limit: 604800, value: 86400, unit: "day"},
	];
	for(const entry of units){
		if(Math.abs(deltaSeconds) < entry.limit){
			return formatter.format(Math.round(deltaSeconds / entry.value), entry.unit);
		}
	}
	return formatter.format(Math.round(deltaSeconds / 604800), "week");
}

function getSelectedDeathHours(){
	const parsed = Math.trunc(Number($("#minimap-death-hours").val()) || 24);
	return Math.min(720, Math.max(24, parsed));
}

function formatDeathWindowLabel(hours){
	const parsed = Math.max(1, Math.trunc(Number(hours) || 24));
	if(parsed % 24 === 0){
		const days = parsed / 24;
		if(days === 1){
			return "24 hours";
		}
		return `${days} days`;
	}
	return `${parsed} hours`;
}

function ViewportToMapPosition(x, y){
	const MapTransform = d3.zoomTransform(D3MapElement.node());
	const ImagePointX = (x - MapTransform.x) / MapTransform.k;
	const ImagePointY = (y - MapTransform.y) / MapTransform.k;
	const MapPointX = MapMinX + Math.floor(ImagePointX);
	const MapPointY = MapMinY + Math.floor(ImagePointY);
	return [MapPointX, MapPointY];
}

function MapPositionToViewport(x, y){
	const MapTransform = d3.zoomTransform(D3MapElement.node());
	return {
		x: ((x - MapMinX + 0.5) * MapTransform.k) + MapTransform.x,
		y: ((y - MapMinY + 0.5) * MapTransform.k) + MapTransform.y,
	};
}

function getDesiredMapSize(){
	const stage = $(".minimap-map-stage");
	const stageWidth = Math.max(320, Math.floor(stage.innerWidth() || 1000));
	const compactLayout = (window.innerWidth || 0) <= 900;
	const horizontalChrome = compactLayout ? 72 : 156;
	const viewportCap = Math.max(360, Math.floor((window.innerHeight || 1000) * (compactLayout ? 0.62 : 0.68)));
	return Math.max(300, Math.min(760, stageWidth - horizontalChrome, viewportCap));
}

function D3AxesSVG_Generate(){
	D3AxesSVG = d3.select(".map-axes svg");
	D3AxesSVG.selectAll("*").remove();

	$(".map-wrapper").css({"width": `${MapSize + 50}px`, "height": `${MapSize + 50}px`, "flex-basis": `${MapSize + 50}px`});
	$(".map").css({"width": `${MapSize}px`, "height": `${MapSize}px`});

	D3AxisXScale = d3.scaleLinear().domain([MapMinX - 0.5, MapMinX + MapSize - 0.5]).range([0, MapSize]);
	D3AxisX = d3.axisBottom(D3AxisXScale).ticks(10);
	D3AxisXG = D3AxesSVG.append("g").attr("transform", `translate(50,${MapSize})`).call(D3AxisX);
	D3AxisXGrid = d3.axisBottom(D3AxisXScale).ticks(10).tickFormat("").tickSize(MapSize);
	D3AxisXGridG = D3AxesSVG.append("g").attr("class", "svg-axis-grid").attr("transform", "translate(50,0)").call(D3AxisXGrid);

	D3AxisYScale = d3.scaleLinear().domain([MapMinY - 0.5, MapMinY + MapSize - 0.5]).range([0, MapSize]);
	D3AxisY = d3.axisLeft(D3AxisYScale).ticks(10);
	D3AxisYG = D3AxesSVG.append("g").attr("transform", "translate(50,0)").call(D3AxisY);
	D3AxisYGrid = d3.axisRight(D3AxisYScale).ticks(10).tickFormat("").tickSize(MapSize);
	D3AxisYGridG = D3AxesSVG.append("g").attr("class", "svg-axis-grid").attr("transform", "translate(50,0)").call(D3AxisYGrid);

	if(D3Zoom){
		D3Zoom.translateExtent([[-100, -100], [MapWidth + 100, MapHeight + 100]]);
	}
}

function resizeMapWorkspace(force = false){
	const nextSize = getDesiredMapSize();
	if(!force && nextSize === MapSize){
		return;
	}
	MapSize = nextSize;
	D3AxesSVG_Generate();
	if(D3MapElement && D3Zoom){
		const transform = d3.zoomTransform(D3MapElement.node());
		D3MapElement.call(D3Zoom.transform, transform);
	}
}

function UpdateScaledMarkers(){
	const scale = Math.max(0.04, 1 / PreviousK);
	$(".map-spawn-marker").css({"transform": `scale(${scale})`, "transform-origin": "center center"});
	$(".map-death-marker").css({"transform": `scale(${scale})`, "transform-origin": "center center"});
}

function HideMapTooltip(){
	$("#map-tooltip").prop("hidden", true).html("");
}

function getActiveDeathGroup(){
	return ActiveDeathGroupKey ? (RecentDeathGroupMap[ActiveDeathGroupKey] || null) : null;
}

function renderDeathTooltip(group){
	if(!group){
		HideMapTooltip();
		return;
	}
	const viewport = MapPositionToViewport(group.x, group.y);
	const tooltip = $("#map-tooltip");
	let html = `<div class="map-tooltip-title">${group.events.length} recent death${group.events.length === 1 ? "" : "s"}</div>`;
	html += `<div class="map-tooltip-list">`;
	for(const death of group.events.slice(0, 5)){
		html += `<div class="map-tooltip-entry">`;
		html += `<div><strong>${escapeHtml(death.player)}</strong> died to <strong>${escapeHtml(death.killer)}</strong></div>`;
		html += `<div class="map-tooltip-meta">Level ${formatNumber(death.level)} · ${formatRelativeTime(death.time)}</div>`;
		html += `</div>`;
	}
	html += `</div>`;
	tooltip.html(html).prop("hidden", false);
	let left = 50 + viewport.x + 18;
	let top = viewport.y + 12;
	const maxLeft = Math.max(10, $(".map-wrapper").innerWidth() - tooltip.outerWidth() - 10);
	const maxTop = Math.max(10, $(".map-wrapper").innerHeight() - tooltip.outerHeight() - 10);
	left = Math.max(10, Math.min(maxLeft, left));
	top = Math.max(10, Math.min(maxTop, top));
	tooltip.css({"left": `${left}px`, "top": `${top}px`});
}

function D3onZoom(){
	MapPositionLeftTop = ViewportToMapPosition(0, 0);
	MapPositionRightBottom = ViewportToMapPosition(MapSize, MapSize);

	$(".map-pan-zoom").css({"transform": `translate(${d3.event.transform.x}px, ${d3.event.transform.y}px) scale(${d3.event.transform.k})`});
	D3AxisXG.call(D3AxisX.scale(d3.event.transform.rescaleX(D3AxisXScale)));
	D3AxisXGridG.call(D3AxisXGrid.scale(d3.event.transform.rescaleX(D3AxisXScale)));
	D3AxisYG.call(D3AxisY.scale(d3.event.transform.rescaleY(D3AxisYScale)));
	D3AxisYGridG.call(D3AxisYGrid.scale(d3.event.transform.rescaleY(D3AxisYScale)));

	PreviousK = d3.event.transform.k;
	MapUpdatesDelayed();
}

let MapUpdatesDelayedTimeout = null;
function MapUpdatesDelayed(){
	if(MapUpdatesDelayedTimeout){
		clearTimeout(MapUpdatesDelayedTimeout);
		MapUpdatesDelayedTimeout = null;
	}
	MapUpdatesDelayedTimeout = setTimeout(function(){
		MapUpdatesDelayedTimeout = null;
		UpdateMapTiles();
		UpdateWorkspaceLabels();
		RenderActiveTags();
		LoadCurrentFloorSpotsForOverlay();
		RenderSelectedCreatureOverlay();
		RenderDeathsOverlay();
		const activeGroup = getActiveDeathGroup();
		if(activeGroup){
			renderDeathTooltip(activeGroup);
		}
	}, 50);
}

function getSelectionSummaryLabel(){
	if(SelectedCreature){
		return SelectedCreature.name || "Selected monster";
	}
	if(hasTaggedCreatures()){
		return TaggedCreatureSlugs.length === 1 ? "1 tagged" : `${TaggedCreatureSlugs.length} tagged`;
	}
	const query = getSearchQuery();
	if(query){
		const matches = getCreatureSearchResults().results.length;
		return matches ? `${matches} match${matches === 1 ? "" : "es"}` : "No matches";
	}
	return "All monsters";
}

function getWorkspaceTitle(){
	if(SelectedCreature){
		return `${SelectedCreature.name} spawns on the map`;
	}
	if(hasTaggedCreatures()){
		return TaggedCreatureSlugs.length === 1 ? "Tagged monster spawns on the map" : `${TaggedCreatureSlugs.length} tagged monsters on the map`;
	}
	const query = getSearchQuery();
	if(query){
		const matches = getCreatureSearchResults().results.length;
		if(isSpawnOverlayEnabled() && !shouldRenderOverviewSpawnMarkers()){
			return matches
				? `Zoom closer to show matching monsters on ${getCurrentFloorLabel()}`
				: "No matching monsters";
		}
		if(matches){
			return `${matches} matching monster${matches === 1 ? "" : "s"} on the map`;
		}
		return "No matching monsters";
	}
	if(isSpawnOverlayEnabled() && !shouldRenderOverviewSpawnMarkers()){
		return `Zoom closer to show monster spawns on ${getCurrentFloorLabel()}`;
	}
	return `All monster spawns on ${getCurrentFloorLabel()}`;
}

function getSelectionEmptyStateText(){
	if(CurrentFloorSpotsLoading){
		return `Loading monster markers for ${getCurrentFloorLabel()}...`;
	}
	if(CurrentFloorSpotsError){
		return CurrentFloorSpotsError;
	}
	if(hasTaggedCreatures()){
		return "Pick a tagged monster to inspect its spawn list.";
	}
	const query = getSearchQuery();
	if(query){
		const matches = getCreatureSearchResults().results.length;
		if(matches && isSpawnOverlayEnabled() && !shouldRenderOverviewSpawnMarkers()){
			return `Zoom closer to reveal ${matches} matching monster${matches === 1 ? "" : "s"} on ${getCurrentFloorLabel()}.`;
		}
		if(matches){
			return `Showing ${matches} matching monster${matches === 1 ? "" : "s"} on the map. Tag one to inspect its spawn list.`;
		}
		return "No matching monsters were found for this search.";
	}
	if(isSpawnOverlayEnabled() && !shouldRenderOverviewSpawnMarkers()){
		return `Zoom closer to reveal all monster spawn markers on ${getCurrentFloorLabel()}.`;
	}
	return "Showing all monsters on this floor. Search or tag one to inspect its spawn list.";
}

function UpdateWorkspaceLabels(){
	$("#minimap-current-floor").text(CurrentZ);
	$("#minimap-selected-name").text(getSelectionSummaryLabel());
	$("#minimap-workspace-title").text(getWorkspaceTitle());
}

function ChangeLevel(NewZ){
	const parsed = Math.trunc(Number(NewZ));
	if(parsed < 0 || parsed > 15 || parsed === CurrentZ){
		UpdateWorkspaceLabels();
		return;
	}
	CurrentZ = parsed;
	$(".map-z-level").removeClass("selected");
	$(".map-z-level").eq(CurrentZ).addClass("selected");
	$(".map-images img.map-image").attr("src", `https://cdn.tibiascape.com/images/minimap/minimap-${CurrentZ}.png`);
	if(SelectedCreatureData){
		const currentSpot = getSpotById(SelectedSpotId);
		if(!currentSpot || Math.trunc(Number(currentSpot.z) || 0) !== CurrentZ){
			const floorSpot = getFirstSpotForFloor(CurrentZ);
			SelectedSpotId = floorSpot ? floorSpot.id : "";
		}
	}
	UpdateWorkspaceLabels();
	RenderSelectedCreaturePanel();
	UpdateMapTiles();
	LoadCurrentFloorSpotsForOverlay();
	RenderSelectedCreatureOverlay();
	if($("#toggle-visibility-deaths").is(":checked")){
		LoadRecentDeaths();
	}else{
		RenderDeathsPanel();
		RenderDeathsOverlay();
	}
}

function GotoPosition(LocationX, LocationY, LocationZ, Zoom = 8.0){
	if(LocationZ !== CurrentZ){
		CurrentZ = Math.trunc(Number(LocationZ) || CurrentZ);
		$(".map-z-level").removeClass("selected");
		$(".map-z-level").eq(CurrentZ).addClass("selected");
		$(".map-images img.map-image").attr("src", `https://cdn.tibiascape.com/images/minimap/minimap-${CurrentZ}.png`);
		UpdateWorkspaceLabels();
		RenderSelectedCreaturePanel();
		resetCurrentFloorSpotsFromCache();
	}
	D3Zoom.scaleTo(D3MapElement, Zoom);
	D3Zoom.translateTo(D3MapElement, LocationX - MapMinX, LocationY - MapMinY);
	window.location.hash = `${LocationX},${LocationY},${CurrentZ}`;
	if($("#toggle-visibility-deaths").is(":checked")){
		LoadRecentDeaths();
	}
}

window.GotoPosition = GotoPosition;

function getCreatureSearchResults(){
	const query = $.trim($("#minimap-creature-search").val() || "").toLowerCase();
	let results = CreatureIndex.slice();
	if(!results.length){
		return {
			query,
			results: [],
			summary: CreatureIndexError || "The monster list is empty right now.",
		};
	}
	if(query){
		results = results.filter((creature) => String(creature.name || "").toLowerCase().includes(query));
		results.sort((left, right) => {
			const leftName = String(left.name || "").toLowerCase();
			const rightName = String(right.name || "").toLowerCase();
			const leftIndex = leftName.indexOf(query);
			const rightIndex = rightName.indexOf(query);
			if(leftIndex !== rightIndex){
				return leftIndex - rightIndex;
			}
			if(right.spotCount !== left.spotCount){
				return right.spotCount - left.spotCount;
			}
			if(right.spawnCount !== left.spawnCount){
				return right.spawnCount - left.spawnCount;
			}
			return leftName.localeCompare(rightName);
		});
		return {
			query,
			results: results.slice(0, 60),
			summary: results.length ? `${results.length} match${results.length === 1 ? "" : "es"}.` : "No monster found.",
		};
	}
	results.sort((left, right) => right.spotCount - left.spotCount || right.spawnCount - left.spawnCount || String(left.name || "").localeCompare(String(right.name || ""), "en", {sensitivity: "base"}));
	return {
		query,
		results: results.slice(0, 40),
		summary: "Popular monsters.",
	};
}

function getCreatureBySlug(slug){
	return CreatureIndex.find((creature) => creature.slug === slug) || null;
}

function RenderActiveTags(){
	const tagsEl = $("#minimap-active-tags");
	const clearEl = $("#minimap-clear-tags");
	if(!hasTaggedCreatures()){
		const query = getSearchQuery();
		if(query){
			const matches = getCreatureSearchResults().results.length;
			const message = matches
				? (shouldRenderOverviewSpawnMarkers()
					? `No tagged monsters. Search is showing ${matches} match${matches === 1 ? "" : "es"}.`
					: `No tagged monsters. Zoom closer to show ${matches} match${matches === 1 ? "" : "es"}.`)
				: "No tagged monsters. Search has no matches right now.";
			tagsEl.html(`<div class="minimap-tag-empty">${escapeHtml(message)}</div>`);
		}else{
			const message = shouldRenderOverviewSpawnMarkers()
				? "No tagged monsters. The map is showing every monster on this floor."
				: "No tagged monsters. Zoom closer to show every monster on this floor.";
			tagsEl.html(`<div class="minimap-tag-empty">${escapeHtml(message)}</div>`);
		}
		clearEl.prop("hidden", true);
		return;
	}
	let html = "";
	for(const slug of TaggedCreatureSlugs){
		const creature = getCreatureBySlug(slug);
		const name = creature?.name || slug;
		html += `<div class="minimap-active-tag">`;
		html += `<button type="button" class="minimap-active-tag-label ${SelectedCreatureSlug === slug ? "is-active" : ""}" data-slug="${escapeHtml(slug)}">${escapeHtml(name)}</button>`;
		html += `<button type="button" class="minimap-active-tag-remove" data-remove-slug="${escapeHtml(slug)}" aria-label="Remove ${escapeHtml(name)} from tagged monsters">&times;</button>`;
		html += `</div>`;
	}
	tagsEl.html(html);
	clearEl.prop("hidden", false);
}

function ensureCreatureTagged(creature){
	const slug = String(creature?.slug || "");
	if(!slug || TaggedCreatureSlugs.includes(slug)){
		return;
	}
	TaggedCreatureSlugs.push(slug);
}

function removeTaggedCreature(slug){
	const normalizedSlug = String(slug || "");
	if(!normalizedSlug || !TaggedCreatureSlugs.includes(normalizedSlug)){
		return;
	}
	TaggedCreatureSlugs = TaggedCreatureSlugs.filter((entry) => entry !== normalizedSlug);
	if(SelectedCreatureSlug === normalizedSlug){
		SelectedCreatureRequestToken++;
		const fallbackSlug = TaggedCreatureSlugs[TaggedCreatureSlugs.length - 1] || "";
		if(fallbackSlug){
			SelectCreatureBySlug(fallbackSlug, {jump: false});
			return;
		}
		SelectedCreature = null;
		SelectedCreatureData = null;
		SelectedCreatureSlug = "";
		SelectedSpotId = "";
	}
	UpdateWorkspaceLabels();
	RenderActiveTags();
	RenderCreatureResults();
	RenderSelectedCreaturePanel();
	LoadCurrentFloorSpotsForOverlay();
	RenderSelectedCreatureOverlay();
}

function LoadCurrentFloorSpots(force = false){
	const floor = Math.max(0, Math.min(15, Math.trunc(Number(CurrentZ) || 0)));
	const cacheKey = getCurrentFloorCacheKey();
	if(!force && FloorSpotsCache[cacheKey]){
		CurrentFloorSpots = FloorSpotsCache[cacheKey];
		CurrentFloorSpotsLoading = false;
		CurrentFloorSpotsError = "";
		RenderSelectedCreaturePanel();
		RenderSelectedCreatureOverlay();
		UpdateWorkspaceLabels();
		return $.Deferred().resolve().promise();
	}
	CurrentFloorSpotsLoading = true;
	CurrentFloorSpotsError = "";
	CurrentFloorSpots = [];
	RenderSelectedCreaturePanel();
	RenderSelectedCreatureOverlay();
	UpdateWorkspaceLabels();
	const requestToken = ++FloorSpotsRequestToken;
	return $.getJSON(`/api/minimap/floors/${floor}/spots`).done(function(payload){
		if(requestToken !== FloorSpotsRequestToken){
			return;
		}
		const spots = Array.isArray(payload?.spots) ? payload.spots : [];
		FloorSpotsCache[cacheKey] = spots;
		CurrentFloorSpots = spots;
		CurrentFloorSpotsError = payload?.status?.searchOnly && payload?.status?.error ? String(payload.status.error) : "";
	}).fail(function(){
		if(requestToken !== FloorSpotsRequestToken){
			return;
		}
		CurrentFloorSpots = [];
		CurrentFloorSpotsError = "Monster markers could not be loaded for this floor.";
	}).always(function(){
		if(requestToken !== FloorSpotsRequestToken){
			return;
		}
		CurrentFloorSpotsLoading = false;
		RenderSelectedCreaturePanel();
		RenderSelectedCreatureOverlay();
		UpdateWorkspaceLabels();
	});
}

function RenderCreatureResults(){
	const summaryEl = $("#minimap-search-summary");
	const resultsEl = $("#minimap-creature-results");
	if(CreatureIndexError){
		summaryEl.text(CreatureIndexError);
		resultsEl.html("");
		return;
	}
	if(!CreatureIndexLoaded){
		summaryEl.text("Loading monster list...");
		resultsEl.html("");
		return;
	}
	const resultState = getCreatureSearchResults();
	let summaryText = CreatureIndexNotice || resultState.summary;
	if(hasTaggedCreatures()){
		summaryText += ` ${TaggedCreatureSlugs.length} tagged.`;
	}
	summaryEl.text(summaryText);
	let html = "";
	for(const creature of resultState.results){
		const isTagged = isCreatureTagged(creature.slug);
		html += `<button type="button" class="minimap-creature-result ${SelectedCreatureSlug === creature.slug ? "is-selected" : ""} ${isTagged ? "is-tagged" : ""}" data-slug="${escapeHtml(creature.slug)}">`;
		html += `<img src="${escapeHtml(creature.image || "https://cdn.tibiascape.com/images/library/monsters/missing.png")}" alt="${escapeHtml(creature.name)}">`;
		html += `<div>`;
		html += `<div class="minimap-creature-name">${escapeHtml(creature.name)}</div>`;
		html += `</div>`;
		html += `</button>`;
	}
	resultsEl.html(html);
}

function getSpotsForFloor(spots, floor){
	return (spots || []).filter((spot) => Math.trunc(Number(spot.z) || 0) === floor);
}

function getSpotById(spotId){
	if(!SelectedCreatureData || !Array.isArray(SelectedCreatureData.spots)){
		return null;
	}
	return SelectedCreatureData.spots.find((spot) => spot.id === spotId) || null;
}

function getFirstSpotForFloor(floor){
	if(!SelectedCreatureData || !Array.isArray(SelectedCreatureData.spots)){
		return null;
	}
	return SelectedCreatureData.spots.find((spot) => Math.trunc(Number(spot.z) || 0) === floor) || SelectedCreatureData.spots[0] || null;
}

function RenderSelectedCreaturePanel(){
	UpdateWorkspaceLabels();
	if(!SelectedCreature){
		$("#minimap-empty-selection").text(getSelectionEmptyStateText()).show();
		$("#minimap-selection-panel").prop("hidden", true);
		return;
	}
	if(!SelectedCreatureData){
		$("#minimap-empty-selection").text(`Loading ${SelectedCreature.name}...`).show();
		$("#minimap-selection-panel").prop("hidden", true);
		return;
	}
	const creature = SelectedCreatureData.creature || SelectedCreature;
	const spots = Array.isArray(SelectedCreatureData.spots) ? SelectedCreatureData.spots : [];
	const visibleSpots = getSpotsForFloor(spots, CurrentZ);
	$("#minimap-empty-selection").hide();
	$("#minimap-selection-panel").prop("hidden", false);
	$("#minimap-selection-image").attr("src", creature.image || "https://cdn.tibiascape.com/images/library/monsters/missing.png");
	$("#minimap-selection-image").attr("alt", creature.name || "Selected creature");
	$("#minimap-selection-title").text(creature.name || "Selected creature");
	$("#minimap-selection-meta").text(hasTaggedCreatures() ? "Tagged on the map. Pick a floor, then a spawn." : "Pick a floor, then a spawn.");

	let floorsHtml = "";
	for(const floor of creature.floors || []){
		floorsHtml += `<button type="button" class="minimap-floor-chip ${CurrentZ === floor ? "is-active" : ""}" data-floor="${floor}">${formatFloorShort(floor)}</button>`;
	}
	$("#minimap-selection-floors").html(floorsHtml);

	let spotsHtml = "";
	for(const [index, spot] of visibleSpots.entries()){
		spotsHtml += `<button type="button" class="minimap-spot-entry ${SelectedSpotId === spot.id ? "is-active" : ""}" data-spot-id="${escapeHtml(spot.id)}">`;
		spotsHtml += `<div class="minimap-spot-title">Spawn ${index + 1}</div>`;
		spotsHtml += `</button>`;
	}
	const emptySpotMessage = CreatureIndexSearchOnly
		? "Spawns are not available on this server yet."
		: (spots.length ? "No spawns on this floor." : "No spawns were found for this monster.");
	$("#minimap-spot-list").html(spotsHtml || `<div class="minimap-empty-state">${emptySpotMessage}</div>`);
}

function RenderSelectedCreatureOverlay(){
	if(!$("#toggle-visibility-spawns").is(":checked")){
		$(".map-spawn-areas").html("");
		$(".map-spawns").html("");
		return;
	}
	let areasHtml = "";
	let markersHtml = "";
	const overlayPadding = getViewportMapPadding(96);
	if(SelectedCreatureData && isCreatureTagged(SelectedCreatureSlug)){
		for(const spot of (SelectedCreatureData.spots || [])){
			if(Math.trunc(Number(spot.z) || 0) !== CurrentZ){
				continue;
			}
			if(!isBoundsVisibleInViewport(spot.minX, spot.maxX, spot.minY, spot.maxY, overlayPadding)){
				continue;
			}
			const width = Math.max(1, (Math.trunc(Number(spot.maxX) || 0) - Math.trunc(Number(spot.minX) || 0)) + 1);
			const height = Math.max(1, (Math.trunc(Number(spot.maxY) || 0) - Math.trunc(Number(spot.minY) || 0)) + 1);
			areasHtml += `<div class="map-spawn-area" style="top: ${Math.trunc(Number(spot.minY) || 0) - MapMinY}px; left: ${Math.trunc(Number(spot.minX) || 0) - MapMinX}px; width: ${width}px; height: ${height}px;"></div>`;
		}
	}
	if(!shouldRenderOverviewSpawnMarkers()){
		$(".map-spawn-areas").html(areasHtml);
		$(".map-spawns").html("");
		return;
	}
	const floorCacheKey = getCurrentFloorCacheKey();
	if(FloorSpotsCache[floorCacheKey] && CurrentFloorSpots !== FloorSpotsCache[floorCacheKey]){
		CurrentFloorSpots = FloorSpotsCache[floorCacheKey];
	}
	if(!CurrentFloorSpotsLoading && !FloorSpotsCache[floorCacheKey]){
		LoadCurrentFloorSpots();
		$(".map-spawn-areas").html(areasHtml);
		$(".map-spawns").html("");
		return;
	}
	const overlaySlugSet = getActiveOverlaySlugSet();
	const isOverviewMode = !hasTaggedCreatures();
	for(const spot of CurrentFloorSpots || []){
		const spotSlug = String(spot.slug || "");
		if(overlaySlugSet && !overlaySlugSet.has(spotSlug)){
			continue;
		}
		if(!isPointVisibleInViewport(spot.x, spot.y, overlayPadding)){
			continue;
		}
		const markerClasses = ["map-spawn-marker"];
		if(SelectedSpotId === spot.id){
			markerClasses.push("is-active");
		}
		if(isOverviewMode){
			markerClasses.push("is-overview");
		}else if(spotSlug === SelectedCreatureSlug){
			markerClasses.push("is-focus");
		}
		const width = Math.max(1, (Math.trunc(Number(spot.maxX) || 0) - Math.trunc(Number(spot.minX) || 0)) + 1);
		const height = Math.max(1, (Math.trunc(Number(spot.maxY) || 0) - Math.trunc(Number(spot.minY) || 0)) + 1);
		const areaLabel = width > 1 || height > 1 ? ` covering ${width}x${height}` : "";
		markersHtml += `<div class="${markerClasses.join(" ")}" style="top: ${Math.trunc(Number(spot.y) || 0) - MapMinY + 0.5}px; left: ${Math.trunc(Number(spot.x) || 0) - MapMinX + 0.5}px;">`;
		markersHtml += `<button type="button" data-spot-id="${escapeHtml(spot.id)}" data-slug="${escapeHtml(spotSlug)}" data-x="${Math.trunc(Number(spot.x) || 0)}" data-y="${Math.trunc(Number(spot.y) || 0)}" data-z="${Math.trunc(Number(spot.z) || 0)}" aria-label="Focus ${escapeHtml(spot.name || "creature")} spawn spot${escapeHtml(areaLabel)}"><img src="${escapeHtml(spot.image || "https://cdn.tibiascape.com/images/library/monsters/missing.png")}" alt=""></button>`;
		markersHtml += `</div>`;
	}
	$(".map-spawn-areas").html(areasHtml);
	$(".map-spawns").html(markersHtml);
	UpdateScaledMarkers();
}

function groupDeathsByTile(deaths){
	const grouped = {};
	for(const death of deaths || []){
		const key = `${death.x}:${death.y}:${death.z}`;
		if(!grouped[key]){
			grouped[key] = {
				key,
				x: Math.trunc(Number(death.x) || 0),
				y: Math.trunc(Number(death.y) || 0),
				z: Math.trunc(Number(death.z) || 0),
				events: [],
			};
		}
		grouped[key].events.push(death);
	}
	const list = Object.values(grouped);
	for(const group of list){
		group.events.sort((left, right) => (Number(right.time) || 0) - (Number(left.time) || 0));
	}
	list.sort((left, right) => (Number(right.events[0]?.time) || 0) - (Number(left.events[0]?.time) || 0));
	return list;
}

function rebuildDeathCollections(deaths){
	RecentDeaths = Array.isArray(deaths) ? deaths.slice() : [];
	const floorDeaths = RecentDeaths.filter((death) => Math.trunc(Number(death.z) || 0) === CurrentZ);
	RecentDeathGroups = groupDeathsByTile(floorDeaths);
	RecentDeathGroupMap = {};
	for(const group of RecentDeathGroups){
		RecentDeathGroupMap[group.key] = group;
	}
	if(ActiveDeathGroupKey && !RecentDeathGroupMap[ActiveDeathGroupKey]){
		ActiveDeathGroupKey = "";
		HideMapTooltip();
	}
}

function RenderDeathsPanel(){
	const summaryEl = $("#minimap-deaths-summary");
	const listEl = $("#minimap-deaths-list");
	if(!$("#toggle-visibility-deaths").is(":checked")){
		summaryEl.text("Turn on Recent deaths to show deaths from every floor.");
		listEl.html("");
		return;
	}
	if(RecentDeathsLoading){
		summaryEl.text("Loading recent deaths...");
		listEl.html("");
		return;
	}
	const hours = getSelectedDeathHours();
	const windowLabel = formatDeathWindowLabel(hours);
	if(!RecentDeaths.length){
		summaryEl.text(`No recent deaths were found on any floor in the last ${windowLabel}.`);
		listEl.html("");
		return;
	}
	const floorCount = new Set(RecentDeaths.map((death) => Math.trunc(Number(death.z) || 0))).size;
	summaryEl.text(`${formatNumber(RecentDeaths.length)} recent deaths in the last ${windowLabel} across ${formatNumber(floorCount)} floor${floorCount === 1 ? "" : "s"}.`);
	let html = "";
	for(const death of RecentDeaths.slice(0, 12)){
		const groupKey = `${death.x}:${death.y}:${death.z}`;
		html += `<button type="button" class="minimap-death-entry ${ActiveDeathGroupKey === groupKey ? "is-active" : ""}" data-group-key="${escapeHtml(groupKey)}" data-x="${death.x}" data-y="${death.y}" data-z="${death.z}">`;
		html += `<div class="minimap-death-title">${escapeHtml(death.player)} · level ${formatNumber(death.level)}</div>`;
		html += `<div class="minimap-death-meta">${escapeHtml(death.killer)} · ${formatRelativeTime(death.time)}</div>`;
		html += `</button>`;
	}
	listEl.html(html);
}

function RenderDeathsOverlay(){
	if(!$("#toggle-visibility-deaths").is(":checked")){
		$(".map-deaths").html("");
		HideMapTooltip();
		return;
	}
	let html = "";
	const overlayPadding = getViewportMapPadding(96);
	for(const group of RecentDeathGroups){
		if(group.key !== ActiveDeathGroupKey && !isPointVisibleInViewport(group.x, group.y, overlayPadding)){
			continue;
		}
		html += `<div class="map-death-marker ${ActiveDeathGroupKey === group.key ? "is-active" : ""}" data-group-key="${escapeHtml(group.key)}" style="top: ${group.y - MapMinY + 0.5}px; left: ${group.x - MapMinX + 0.5}px;">`;
		html += `<button type="button" class="map-death-hitbox" data-group-key="${escapeHtml(group.key)}" aria-label="Show recent deaths at ${escapeHtml(formatCoordinates(group.x, group.y, group.z))}"><img class="map-death-icon" src="https://cdn.tibiascape.com/images/skull.png" alt=""></button>`;
		if(group.events.length > 1){
			html += `<div class="map-death-count">${formatNumber(group.events.length)}</div>`;
		}
		html += `</div>`;
	}
	$(".map-deaths").html(html);
	UpdateScaledMarkers();
	if(ActiveDeathGroupKey){
		renderDeathTooltip(getActiveDeathGroup());
	}
}

function OpenDeathGroup(groupKey, options = {}){
	const group = RecentDeathGroupMap[groupKey] || null;
	if(!group){
		return;
	}
	ActiveDeathGroupKey = groupKey;
	RenderDeathsPanel();
	RenderDeathsOverlay();
	renderDeathTooltip(group);
	if(options.center){
		GotoPosition(group.x, group.y, group.z, Math.max(8, PreviousK));
	}
}

function LoadRecentDeaths(force = false){
	if(!$("#toggle-visibility-deaths").is(":checked")){
		RecentDeaths = [];
		RecentDeathGroups = [];
		RecentDeathGroupMap = {};
		RecentDeathsLoading = false;
		ActiveDeathGroupKey = "";
		RenderDeathsPanel();
		RenderDeathsOverlay();
		return $.Deferred().resolve().promise();
	}
	const hours = getSelectedDeathHours();
	const cacheKey = `${hours}`;
	if(!force && DeathsCache[cacheKey]){
		rebuildDeathCollections(DeathsCache[cacheKey]);
		RecentDeathsLoading = false;
		RenderDeathsPanel();
		RenderDeathsOverlay();
		return $.Deferred().resolve().promise();
	}
	RecentDeathsLoading = true;
	RecentDeaths = [];
	RecentDeathGroups = [];
	RecentDeathGroupMap = {};
	ActiveDeathGroupKey = "";
	HideMapTooltip();
	RenderDeathsPanel();
	RenderDeathsOverlay();
	return $.getJSON(`/api/minimap/deaths/recent?hours=${hours}`).done(function(payload){
		DeathsCache[cacheKey] = Array.isArray(payload?.deaths) ? payload.deaths : [];
		rebuildDeathCollections(DeathsCache[cacheKey]);
	}).fail(function(){
		RecentDeaths = [];
		RecentDeathGroups = [];
		RecentDeathGroupMap = {};
		ActiveDeathGroupKey = "";
		HideMapTooltip();
	}).always(function(){
		RecentDeathsLoading = false;
		RenderDeathsPanel();
		RenderDeathsOverlay();
	});
}

function clearSelection(){
	SelectedCreatureRequestToken++;
	TaggedCreatureSlugs = [];
	SelectedCreature = null;
	SelectedCreatureData = null;
	SelectedCreatureSlug = "";
	SelectedSpotId = "";
	UpdateWorkspaceLabels();
	RenderActiveTags();
	RenderCreatureResults();
	RenderSelectedCreaturePanel();
	LoadCurrentFloorSpotsForOverlay();
	RenderSelectedCreatureOverlay();
}

function getPreferredSelectedSpot(preferredSpotId = ""){
	if(!SelectedCreatureData || !Array.isArray(SelectedCreatureData.spots)){
		return null;
	}
	const normalizedSpotId = String(preferredSpotId || "");
	if(normalizedSpotId){
		const preferredSpot = SelectedCreatureData.spots.find((spot) => spot.id === normalizedSpotId) || null;
		if(preferredSpot){
			return preferredSpot;
		}
	}
	return getFirstSpotForFloor(CurrentZ) || SelectedCreatureData.spots[0] || null;
}

function ActivateSpot(spotId, options = {}){
	const spot = getSpotById(spotId);
	if(!spot){
		return;
	}
	SelectedSpotId = spot.id;
	RenderSelectedCreaturePanel();
	RenderSelectedCreatureOverlay();
	if(options.jump !== false){
		GotoPosition(spot.x, spot.y, spot.z, options.zoom || 8);
	}
}

function SelectCreatureBySlug(slug, options = {}){
	const creature = getCreatureBySlug(slug);
	if(!creature){
		clearSelection();
		return;
	}
	ensureCreatureTagged(creature);
	SelectedCreature = creature;
	SelectedCreatureSlug = creature.slug;
	SelectedSpotId = "";
	UpdateWorkspaceLabels();
	RenderActiveTags();
	RenderCreatureResults();
	RenderSelectedCreaturePanel();
	LoadCurrentFloorSpotsForOverlay();
	const cached = CreatureDetailsCache[slug];
	if(cached){
		SelectedCreatureData = cached;
		const initialSpot = getPreferredSelectedSpot(options.preferredSpotId);
		SelectedSpotId = initialSpot ? initialSpot.id : "";
		RenderSelectedCreaturePanel();
		RenderSelectedCreatureOverlay();
		if(options.jump !== false && initialSpot){
			GotoPosition(initialSpot.x, initialSpot.y, initialSpot.z, options.zoom || 8);
		}
		return;
	}
	SelectedCreatureData = null;
	RenderSelectedCreaturePanel();
	RenderSelectedCreatureOverlay();
	const requestToken = ++SelectedCreatureRequestToken;
	$.getJSON(`/api/minimap/creatures/${encodeURIComponent(slug)}/spawns`).done(function(payload){
		if(requestToken !== SelectedCreatureRequestToken){
			return;
		}
		CreatureDetailsCache[slug] = payload;
		SelectedCreatureData = payload;
		const firstSpot = getPreferredSelectedSpot(options.preferredSpotId);
		SelectedSpotId = firstSpot ? firstSpot.id : "";
		RenderSelectedCreaturePanel();
		RenderSelectedCreatureOverlay();
		if(options.jump !== false && firstSpot){
			GotoPosition(firstSpot.x, firstSpot.y, firstSpot.z, options.zoom || 8);
		}
	}).fail(function(){
		if(requestToken !== SelectedCreatureRequestToken){
			return;
		}
		SelectedCreatureData = {
			creature,
			spawns: [],
			spots: [],
		};
		RenderSelectedCreaturePanel();
		RenderSelectedCreatureOverlay();
	});
}

function UpdateMapTiles(){
	if(!$("#toggle-visibility-tiles").is(":checked")){
		$(".map-tiles").html("");
		return;
	}

	const available = [
		{"zoom": 1, "tiles": 32, "size": 32},
		{"zoom": 2, "tiles": 64, "size": 16},
		{"zoom": 3, "tiles": 128, "size": 8},
		{"zoom": 4, "tiles": 256, "size": 4},
		{"zoom": 5, "tiles": 512, "size": 2},
	];

	let selected = null;
	const visibleTiles = Math.abs(MapPositionRightBottom[0] - MapPositionLeftTop[0]);
	for(const entry of available){
		const visibleImages = visibleTiles / entry.tiles;
		if(visibleImages < 3.0){
			selected = entry;
			break;
		}
	}

	if(selected){
		const sectorSize = selected.tiles;
		const fx = Math.trunc(MapPositionLeftTop[0] / sectorSize);
		const tx = Math.trunc(MapPositionRightBottom[0] / sectorSize);
		const fy = Math.trunc(MapPositionLeftTop[1] / sectorSize);
		const ty = Math.trunc(MapPositionRightBottom[1] / sectorSize);
		let html = "";
		for(let sx = fx; sx <= tx; sx++){
			for(let sy = fy; sy <= ty; sy++){
				const imageKey = `${selected.zoom}/${sx}-${sy}-${CurrentZ}`;
				if(!MapTilesCache[imageKey]){
					const img = new Image();
					img.src = `https://cdn.tibiascape.com/images/map/${imageKey}.png`;
					MapTilesCache[imageKey] = img;
				}
				const x = sx * sectorSize;
				const y = sy * sectorSize;
				html += `<img src="https://cdn.tibiascape.com/images/map/${imageKey}.png" style="top: ${y - MapMinY}px; left: ${x - MapMinX}px;">`;
			}
		}
		$(".map-tiles").html(html);
		$(".map-tiles img").css("transform", `scale(${1 / selected.size})`);
	}else{
		$(".map-tiles").html("");
	}
}

function LoadCreatureIndex(){
	if(CreatureResultsLoading){
		return;
	}
	CreatureResultsLoading = true;
	RenderCreatureResults();
	$.getJSON("/api/minimap/creatures").done(function(payload){
		CreatureIndex = Array.isArray(payload?.creatures) ? payload.creatures : [];
		CreatureIndexLoaded = true;
		CreatureIndexError = CreatureIndex.length > 0 ? "" : (payload?.status?.error ? String(payload.status.error) : "");
		CreatureIndexNotice = payload?.status?.searchOnly && payload?.status?.error ? String(payload.status.error) : "";
		CreatureIndexSearchOnly = Boolean(payload?.status?.searchOnly);
	}).fail(function(){
		CreatureIndex = [];
		CreatureIndexLoaded = true;
		CreatureIndexError = "The monster list could not be loaded.";
		CreatureIndexNotice = "";
		CreatureIndexSearchOnly = false;
	}).always(function(){
		CreatureResultsLoading = false;
		RenderCreatureResults();
		RenderActiveTags();
		UpdateWorkspaceLabels();
	});
}

function renderHousesPrestige(){
	$.getJSON("https://cdn.tibiascape.com/houses-prestige.json").done(function(data){
		let html = `<table>`;
		html += `<tr bgcolor="#151b2e">`;
		html += `<th style="background-color:transparent;">World</th>`;
		html += `<th style="background-color:transparent;">House</th>`;
		html += `<th style="background-color:transparent;">Player</th>`;
		html += `<th style="background-color:transparent;">Prestige</th>`;
		html += `<th style="background-color:transparent;">View</th>`;
		html += `</tr>`;
		for(const house of data){
			html += `<tr bgcolor="#152238">`;
			html += `<td>${escapeHtml(house.world)}</td>`;
			html += `<td>${escapeHtml(house.name)}</td>`;
			html += `<td>${escapeHtml(house.player)}</td>`;
			html += `<td>${escapeHtml(house.value)}</td>`;
			if(house.hidden){
				html += `<td>Increase Prestige</td>`;
			}else{
				const center = Array.isArray(house.center) ? house.center : [0, 0, 7];
				html += `<td><button type="button" class="minimap-house-jump" data-x="${Math.trunc(Number(center[0]) || 0)}" data-y="${Math.trunc(Number(center[1]) || 0)}" data-z="${Math.trunc(Number(center[2]) || 7)}">View on map</button></td>`;
			}
			html += `</tr>`;
		}
		html += `</table>`;
		$("#houses-prestige").html(html);
	}).fail(function(){
		$("#houses-prestige").html(`<div class="minimap-empty-state">Prestige houses could not be loaded right now.</div>`);
	});
}

$(document).ready(function(){
	MapSize = getDesiredMapSize();
	D3AxesSVG_Generate();

	D3Zoom = d3.zoom().scaleExtent([0.4, 50]).translateExtent([[-100, -100], [MapWidth + 100, MapHeight + 100]]).wheelDelta(function(){
		return -d3.event.deltaY * (d3.event.deltaMode === 1 ? 0.05 : d3.event.deltaMode ? 1 : 0.002) / 2;
	}).on("zoom", D3onZoom);
	D3MapElement = d3.select(".map");
	D3MapElement.call(D3Zoom);

	const WindowUrlHash = window.location.hash.substr(1);
	if(/^([0-9]){5},([0-9]){5},([0-9]){1,2}$/.test(WindowUrlHash)){
		const Position = WindowUrlHash.split(",");
		CurrentZ = Math.max(0, Math.min(15, parseInt(Position[2], 10) || 7));
		D3Zoom.scaleTo(D3MapElement, 8);
		D3Zoom.translateTo(D3MapElement, parseInt(Position[0], 10) - MapMinX, parseInt(Position[1], 10) - MapMinY);
	}else{
		D3Zoom.scaleTo(D3MapElement, 0.5);
		D3Zoom.translateTo(D3MapElement, MapWidth / 2, MapHeight / 2);
	}

	$(".map-z-level").eq(CurrentZ).addClass("selected");
	$(".map-images img.map-image").width(MapWidth).height(MapHeight);
	$(".map-images img.map-image").attr("src", `https://cdn.tibiascape.com/images/minimap/minimap-${CurrentZ}.png`);
	UpdateWorkspaceLabels();
	RenderActiveTags();
	RenderSelectedCreaturePanel();
	if($("#toggle-visibility-deaths").is(":checked")){
		LoadRecentDeaths(true);
	}else{
		RenderDeathsPanel();
	}
	LoadCreatureIndex();
	LoadCurrentFloorSpotsForOverlay();
	RenderSelectedCreatureOverlay();
	renderHousesPrestige();
	resizeMapWorkspace(true);

	$(".map-z-level").on("click", function(){
		const selectedZ = $(this).text();
		ChangeLevel(selectedZ);
	});

	$("#toggle-visibility-tiles").on("input", function(){
		UpdateMapTiles();
	});

	$("#toggle-visibility-spawns").on("input", function(){
		if($(this).is(":checked")){
			LoadCurrentFloorSpotsForOverlay();
			RenderSelectedCreatureOverlay();
			return;
		}
		RenderSelectedCreatureOverlay();
	});

	$("#toggle-visibility-deaths").on("input", function(){
		LoadRecentDeaths(true);
	});

	$("#minimap-death-hours").on("change", function(){
		DeathsCache = {};
		LoadRecentDeaths(true);
	});

	$("#minimap-creature-search").on("input", function(){
		RenderCreatureResults();
		RenderActiveTags();
		RenderSelectedCreaturePanel();
		LoadCurrentFloorSpotsForOverlay();
		RenderSelectedCreatureOverlay();
		UpdateWorkspaceLabels();
	});

	$("#minimap-creature-search").on("keydown", function(event){
		if(event.key === "Enter"){
			const resultState = getCreatureSearchResults();
			if(resultState.results[0]){
				event.preventDefault();
				SelectCreatureBySlug(resultState.results[0].slug);
			}
		}
	});

	$("#minimap-creature-results").on("click", ".minimap-creature-result", function(){
		const slug = $(this).data("slug");
		if(slug){
			SelectCreatureBySlug(String(slug), {jump: false});
		}
	});

	$("#minimap-active-tags").on("click", ".minimap-active-tag-label", function(){
		const slug = $(this).data("slug");
		if(slug){
			SelectCreatureBySlug(String(slug), {jump: false});
		}
	});

	$("#minimap-active-tags").on("click", ".minimap-active-tag-remove", function(){
		const slug = $(this).data("remove-slug");
		if(slug){
			removeTaggedCreature(String(slug));
		}
	});

	$("#minimap-clear-tags").on("click", function(){
		clearSelection();
	});

	$("#minimap-selection-floors").on("click", ".minimap-floor-chip", function(){
		const floor = Math.trunc(Number($(this).data("floor")) || CurrentZ);
		const spot = getFirstSpotForFloor(floor);
		if(spot){
			ActivateSpot(spot.id, {jump: true, zoom: 8});
		}else{
			ChangeLevel(floor);
		}
	});

	$("#minimap-spot-list").on("click", ".minimap-spot-entry", function(){
		const spotId = $(this).data("spot-id");
		if(spotId){
			ActivateSpot(String(spotId), {jump: true, zoom: 8});
		}
	});

	$(".map-spawns").on("click", "button[data-spot-id]", function(event){
		event.preventDefault();
		event.stopPropagation();
		const spotId = $(this).data("spot-id");
		const slug = $(this).data("slug");
		const x = Math.trunc(Number($(this).data("x")) || 0);
		const y = Math.trunc(Number($(this).data("y")) || 0);
		const z = Math.trunc(Number($(this).data("z")) || CurrentZ);
		if(slug){
			SelectCreatureBySlug(String(slug), {jump: false, preferredSpotId: spotId, zoom: 8});
		}
		if(spotId && SelectedCreatureSlug === String(slug || "")){
			SelectedSpotId = String(spotId);
			RenderSelectedCreaturePanel();
			RenderSelectedCreatureOverlay();
		}
		if(x > 0 && y > 0){
			GotoPosition(x, y, z, Math.max(8, PreviousK));
		}
	});

	$(".map-deaths").on("click", ".map-death-hitbox", function(event){
		event.preventDefault();
		event.stopPropagation();
		const groupKey = $(this).data("group-key");
		if(groupKey){
			OpenDeathGroup(String(groupKey));
		}
	});

	$("#minimap-deaths-list").on("click", ".minimap-death-entry", function(){
		const groupKey = $(this).data("group-key");
		const x = Math.trunc(Number($(this).data("x")) || 0);
		const y = Math.trunc(Number($(this).data("y")) || 0);
		const z = Math.trunc(Number($(this).data("z")) || CurrentZ);
		if(groupKey){
			ActiveDeathGroupKey = String(groupKey);
		}
		GotoPosition(x, y, z, 8);
		RenderDeathsPanel();
		RenderDeathsOverlay();
	});

	$("#houses-prestige").on("click", ".minimap-house-jump", function(){
		const x = Math.trunc(Number($(this).data("x")) || 0);
		const y = Math.trunc(Number($(this).data("y")) || 0);
		const z = Math.trunc(Number($(this).data("z")) || 7);
		GotoPosition(x, y, z, 8);
		$(".map").get(0)?.scrollIntoView({behavior: "smooth", block: "nearest"});
	});

	$(".map").on("click", function(){
		ActiveDeathGroupKey = "";
		RenderDeathsPanel();
		RenderDeathsOverlay();
		HideMapTooltip();
	});

	$(document).on("click", function(event){
		if(!$(event.target).closest(".map-death-hitbox, #map-tooltip, .minimap-death-entry").length && ActiveDeathGroupKey){
			ActiveDeathGroupKey = "";
			RenderDeathsPanel();
			RenderDeathsOverlay();
			HideMapTooltip();
		}
	});

	$(window).on("resize", function(){
		resizeMapWorkspace();
	});

	$(window).on("load", function(){
		resizeMapWorkspace(true);
	});
});
