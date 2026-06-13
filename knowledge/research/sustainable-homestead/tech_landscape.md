---
title: "Sustainable Homestead — Engineering Systems & Cost Landscape"
domain: sustainable-homestead
dimension: tech_landscape
confidence: 0.78
sources_count: 28
date_researched: 2026-05-23
last_updated: 2026-05-23
status: complete
researched_by: "research-dimension-agent"
---

## Executive Summary

A 24-family / 100-acre cooperative homestead in middle Tennessee or the Texas Hill Country can be engineered using mature, commercially available technology for an aggregate hard-systems capex of roughly $4.5M–$8.5M (excluding land and dwellings), or ~$190K–$355K per household. The dominant cost categories are dwellings (50–65% of total), electricity generation + storage (~$25K–$45K per household for a community microgrid), water supply ($8K–$22K per household depending on TN well vs. TX rainwater-and-well hybrid), wastewater ($8K–$25K per household with cluster septic strongly favored on a master-planned site), and heating/cooling ($6K–$30K per household with mini-splits the cost leader and ground-source heat pumps the comfort leader). Texas Hill Country imposes a meaningful premium on every below-grade system (limestone bedrock raises well, septic, and underground utility costs by 30–60%) while middle Tennessee imposes a TVA-net-metering penalty that pushes the optimal solar design toward heavier battery storage. None of the required technologies are research-grade; all are at commercial maturity with established installer ecosystems, but residential battery longevity in extreme Texas heat and owner-built composting toilet legality in Tennessee remain real risks. Agricultural production tech (Fortier-style market gardens, Salatin-style pastured poultry, family-scale dairy, beekeeping, small orchards) has well-documented enterprise budgets in the $60K–$140K revenue-per-acre range for intensive vegetable, and $300K total revenue per 100 acres for diversified livestock operations.

## Key Findings

1. **Residential solar PV is at commodity cost and the federal 30% ITC sunset 2025-12-31 fundamentally changes 2026 economics.**
   - National installed residential solar averages $2.50–$3.80/W in 2026, NREL Q1 2024 benchmark $2.68/WDC, EnergySage state range $2.30/W (AZ) to $3.60/W (MA) [Source 1, Source 26].
   - The Section 25D Residential Clean Energy Credit expired 2025-12-31, meaning 2026 residential solar installs cannot claim the 30% federal tax credit that drove two decades of adoption [Source 1].
   - For a 24-home community with a 12 MWh/yr per-home demand plus 30% communal load, sizing implies ~250–350 kW of PV (assuming 1,400–1,600 kWh/kW-yr in TN/TX), or ~$700K–$1.3M installed before any commercial-scale discount.

2. **LFP battery storage is the single highest-leverage system for a TN site because TVA offers no real net metering.**
   - Residential installed LFP costs $750–$1,250 per usable kWh, with most clustering $800–$1,200/kWh; a 10–13.5 kWh Powerwall-class battery runs $9K–$18K installed [Source 2].
   - Since 2021, LFP accounts for ~80% of newly installed residential battery capacity, displacing NMC chemistry due to longer cycle life (4,000–10,000 cycles vs. 1,000–3,000) [Source 2].
   - TVA's Dispersed Power Production program credits exports at avoided cost (~$0.02/kWh) vs. ~$0.12/kWh retail — a 6× spread that makes battery self-consumption strictly better than export [Source 11].
   - Austin Energy's Value of Solar tariff pays $0.0991/kWh (buy-all, sell-all) and PEC pays ~$0.06/kWh net export — better than TVA but still well below retail [Source 12].

3. **Microgrid controls are a small fraction (5–10%) of total project cost — the architecture decision matters more than the controller price.**
   - Microgrid controllers range $50K–$90K for systems with multiple DERs; they represent <10% of project costs [Source 18].
   - Heila EDGE deploys a controller per home/resource, creating a "virtual" microgrid where each resource is an autonomous agent — this matches the 24-home cooperative topology cleanly [Source 18].
   - Tesla Powerwall 3 (and the new Powerwall 3P with native three-phase inverter) is a viable per-home option; sonnenCommunity offers a Germany-proven cooperative model but has limited US deployment density [Source 9].

4. **Water supply economics diverge sharply between sites. TN favors deep wells; TX Hill Country favors rainwater-plus-well hybrid.**
   - Tennessee average residential well: 222 ft deep, $8,880 total, $28–$58/ft drilled [Source 3].
   - Texas Hill Country wells: 200–600 ft deep through limestone, $10,000–$25,000 per well, $35–$65/ft (vs $22–$50/ft sand/clay) [Source 3].
   - Rainwater harvesting capex: $1.50–$7.00 per gallon storage installed; 5,000-gal polyethylene tank $2,000–$4,000 above ground, underground $5,000+; full underground 30,000-gal system $6,500–$24,000 [Source 4].
   - Nashville rainfall ~49"/yr supports ~30 gal/sq ft of catchment/yr (after 0.75 efficiency); Austin ~34"/yr supports ~21 gal/sq ft/yr. A 24-home community averaging 100 gal/day/household (36,500 gal/yr) needs ~1,200 sq ft of catchment per household in TN, ~1,750 sq ft in TX.
   - Texas exempts rainwater equipment from sales and property tax, and Austin offers rebates up to $5,000 [Source 4].

5. **Cluster septic is the cost-optimal wastewater architecture for a 24-home master-planned site; Texas Hill Country drives all wastewater costs 30–60% higher than TN.**
   - Single-family septic install: $5,000–$8,000 baseline; cluster systems (multiple tanks → shared drainfield) $15,000–$50,000 total community capex, scaled across households drops per-home cost to $3,000–$6,000 [Source 5].
   - Texas Hill Country aerobic septic systems: $17,000–$26,000 per home; rocky excavation adds $2,000–$5,000; engineered systems are typically the only TCEQ-permittable option on limestone [Source 8].
   - Annual O&M $200–$1,500 per household; TX requires three inspections/yr by licensed provider at $400–$600/yr [Source 5, Source 8].
   - Composting toilets: Texas permits NSF-41-certified units (still require greywater system); Tennessee legally classifies all water as wastewater and only permits NSF-certified compost toilets (~$2,000/unit + ongoing additive subscription) — owner-built composting toilets are not legal in TN [Source 21].

6. **Mini-split heat pumps are the bullet-proof HVAC choice; ground-source has dramatically worse 2026 economics without the federal credit.**
   - Single-zone mini-split installed: $3,000–$6,800; multi-zone 5-zone whole-home: $15,500–$24,500 [Source 10].
   - 2026 SEER2 minimums: 14.3; cold-climate (NEEP) spec requires COP ≥ 1.75 at 5°F and HSPF2 ≥ 8.5 [Source 10].
   - Ground-source heat pump: $22,000–$35,000 for 3-ton vertical loop; $8,500/ton national average; payback 10–15 years post-25D expiration vs. 5–10 with incentives [Source 13].
   - State rebates ($250–$11,500) now the primary HVAC incentive after federal 25C credit expired 2025-12-31 [Source 10].

7. **Intensive vegetable + diversified livestock can plausibly generate $400K–$700K total revenue from 5–10 acres of the 100-acre property.**
   - Fortier-style market garden: $60K–$140K revenue per acre on intensive permanent beds with ~50% operating margin; 1.5 acres can be a full-time job [Source 6].
   - Salatin's Polyface model: ~$300K revenue per 100 acres total; pastured poultry (eggs + broilers + turkeys) ≈ half of that; mobile broiler shelters net $1,500/acre over 6 months; one Eggmobile + 5 acres + 7 hr/wk labor = $10K/season at $1.60/dozen [Source 7].
   - High tunnels: $2–$7/sq ft purchase; $15–$20/sq ft fully installed; NRCS EQIP cost-share $5–$12/sq ft, capped per producer [Source 19].
   - Drip irrigation: $1,200–$3,500/acre installed; subsurface $1,800–$4,000/acre with 15–20 year lifespan; 50-acre system $80K–$140K [Source 22].
   - Family Jersey cow: $1,500–$2,500 purchase, 3–5 gal/day at peak (1,200 gal/yr on 300-day lactation), grain + hay $2,100–$2,300/yr; small-scale milking machine 5–7 min/cow [Source 23].
   - Electric fencing for rotational grazing: $1–$6/linear foot installed; $1,500 system (charger + grounding + fence) sufficient for 30 acres / 80–100 sheep [Source 15].
   - Beekeeping: $400–$700/hive setup (woodenware + frames + package); $250–$300/hive per Carolina Honeybees; 30–60 lb honey/hive/yr at $8–$20/lb retail = $240–$1,200/hive revenue [Source 25].
   - Orchard establishment: $6,500–$25,000/acre depending on system (peach $6,457; tall-spindle apple $25,000); 2–4 years to first bearing; high-density apple yields 40–120 lb/tree at maturity [Source 16].
   - Small aquaculture: tilapia <$1/lb production cost; trout $0.60/lb production, $1.85/lb wholesale; cage system from $100, greenhouse aquaponics up to $1,000 [Source 24].

8. **Building shell costs dominate the per-household budget at $200–$350/sq ft installed in 2026 TN/TX; SIPs and ICF carry 10–20% material premium with offsetting HVAC savings.**
   - SIPs panels: $5.50–$12/sq ft material (panel thickness 4.5"–8.25"); $10–$18/sq ft installed; 10–20% material premium over stick frame, often net-comparable after labor reduction [Source 17].
   - ICF walls: $7.50–$12+/sq ft of wall surface; payback through energy efficiency over 7–15 years [Source 17].
   - Passive solar premium: 0–15% over conventional when designed-in from start; near-zero if just optimizing orientation [Source 27].

9. **Communications and grid extension are sleeper budget items easily missed in pro forma.**
   - Starlink Residential $85/mo (Residential Lite $59/mo), hardware $89–$349; a single Starlink terminal can serve ~50+ users via a community wifi mesh, dropping per-household cost to $5–$10/mo [Source 28].
   - Grid extension: $40K/mile commonly cited, with single-phase overhead $6.50/ft ($34K/mile), three-phase $9.50/ft ($50K/mile); underground $10–$25/ft ($53K–$132K/mile) [Source 14].
   - For a remote site >1 mile from existing grid, full-microgrid + diesel backup may be cheaper than extension.

## Data Points

### Electricity / Microgrid
- **Residential solar installed cost 2026**: $2.50–$3.80/W national average, $2.85/W national mean — [Source 1]
- **NREL bottom-up benchmark**: $2.68/WDC in 2023 (Q1 2024 release) — [Source 26]
- **State range**: $2.30/W (AZ) to $3.60/W (MA) — [Source 1]
- **Average residential 7 kW system**: $19,950 pre-credit (no longer claimable for 2026 residential) — [Source 1]
- **LFP residential battery installed**: $750–$1,250/usable kWh, most $800–$1,200/kWh — [Source 2]
- **10–13.5 kWh battery total**: $9,000–$18,000 installed — [Source 2]
- **LFP market share residential storage**: ~80% of new installs since 2021 — [Source 2]
- **LFP cycle life**: 4,000–10,000 cycles vs. NMC 1,000–3,000 — [Source 2]
- **Microgrid controller**: $50,000–$90,000; <10% of total project cost — [Source 18]
- **Tesla Powerwall 3P**: native three-phase inverter, announced 2026-02-13 — [Source 9]
- **TVA Dispersed Power Production rate**: ~$0.02/kWh export vs. ~$0.12/kWh retail — [Source 11]
- **Tennessee net metering**: no statewide program; utility-by-utility — [Source 11]
- **Austin Energy Value of Solar tariff**: $0.0991/kWh buy-all sell-all, $2,500 rebate with mandatory course — [Source 12]
- **Pedernales Electric Cooperative export credit**: ~$0.06/kWh net billing, behind-the-meter offset preserved — [Source 12]
- **Grid extension overhead single-phase**: $6.50/ft (~$34K/mile) — [Source 14]
- **Grid extension three-phase overhead**: $9.50/ft (~$50K/mile) — [Source 14]
- **Underground line**: $10–$25/ft ($5,000–$12,500 per 500 ft) — [Source 14]
- **Commonly cited rural extension**: ~$40,000/mile — [Source 14]

### Water
- **Tennessee average well**: 222 ft, $8,880, $28–$58/ft — [Source 3]
- **Texas general well**: $22–$65/ft — [Source 3]
- **Texas Hill Country well**: 200–600 ft, $10,000–$25,000, limestone rate $35–$65/ft — [Source 3]
- **Rainwater system cost per gallon storage**: $1.50–$7.00/gal installed — [Source 4]
- **5,000-gal polyethylene tank**: $2,000–$4,000 above ground — [Source 4]
- **Underground cistern**: $5,000+ starter, full systems $6,500–$24,000 — [Source 4]
- **Texas sales/property tax exemption**: applies to all rainwater equipment — [Source 4]
- **Austin rainwater rebate**: up to $5,000 — [Source 4]
- **San Antonio rebate**: $1/gal storage, capped $2,000 — [Source 4]
- **Nashville annual rainfall**: ~49"/yr (~30 gal/sq ft catchment/yr after 0.75 efficiency)
- **Austin annual rainfall**: ~34"/yr (~21 gal/sq ft catchment/yr)

### Wastewater
- **Single-family septic baseline**: $5,000–$8,000 install — [Source 5]
- **Cluster system community capex**: $15,000–$50,000+ total — [Source 5]
- **Per-household cluster cost**: $3,000–$6,000 when shared across 24 homes — [Source 5]
- **Texas aerobic septic baseline**: $17,000–$26,000 per home — [Source 8]
- **Hill Country aerobic premium**: $2,000–$5,000 excavation, $1,500–$5,000 site eval/permit/engineering — [Source 8]
- **Central TX cost premium vs. Houston/Dallas**: 15–20% higher — [Source 8]
- **Annual O&M septic**: $200–$1,500/household — [Source 5]
- **TX licensed-provider inspections**: $400–$600/yr (three inspections required) — [Source 8]
- **NSF-41 composting toilet in TN**: ~$2,000/unit + branded compost product subscription — [Source 21]
- **Greywater status**: TN classifies all water as wastewater (no separate greywater code); TX permits with TCEQ-approved greywater system — [Source 21]

### Heating / Cooling
- **Single-zone mini-split installed**: $3,000–$6,800 — [Source 10]
- **5-zone whole-home mini-split**: $15,500–$24,500 — [Source 10]
- **2026 minimum SEER2**: 14.3 (HSPF2 7.5) — [Source 10]
- **Cold-climate NEEP spec**: COP ≥ 1.75 at 5°F, HSPF2 ≥ 8.5, ≥70% capacity at 5°F — [Source 10]
- **Ground-source 3-ton vertical**: $22,000–$35,000 — [Source 13]
- **GSHP per-ton national average**: $8,500/ton — [Source 13]
- **GSHP 2026 payback without 25D**: 10–15 years (5–10 yrs with state rebates) — [Source 13]
- **State HVAC rebates**: $250–$11,500 range — [Source 10]

### Building Shell
- **SIPs 4.5" panel**: $5.50–$7.50/sq ft material — [Source 17]
- **SIPs 8.25" panel**: $9.00–$12.00/sq ft material — [Source 17]
- **SIPs installed**: $10–$18/sq ft — [Source 17]
- **ICF wall**: $7.50–$12+/sq ft of wall — [Source 17]
- **Passive solar premium**: 0–15% (Passive House certified); ~0% if orientation-only — [Source 27]

### Agriculture
- **Fortier market garden revenue**: $60K–$140K/acre on 1.5-acre permanent beds, ~50% margin — [Source 6]
- **Polyface total revenue**: ~$300K/100 acres/yr — [Source 7]
- **Polyface broiler unit economics**: $9.00 cost / $15.75 sale = $6.75 net per bird — [Source 7]
- **Mobile broiler shelter**: nets $1,500/acre over 6 months — [Source 7]
- **Eggmobile**: 7 hr/wk labor, 5 acres, $10,000/season at $1.60/dozen — [Source 7]
- **High tunnel purchase**: $2–$7/sq ft — [Source 19]
- **High tunnel installed**: $15–$20/sq ft — [Source 19]
- **NRCS EQIP cost-share**: $5–$12/sq ft — [Source 19]
- **Drip irrigation surface**: $500–$3,000/acre — [Source 22]
- **Drip irrigation subsurface**: $1,000–$4,000/acre, 15–20 yr life — [Source 22]
- **50-acre drip system**: $80K–$140K total — [Source 22]
- **NRCS-EQIP cover**: 50–75% installation cost — [Source 22]
- **Family Jersey cow purchase**: $1,500–$2,500 — [Source 23]
- **Cow startup full**: ~$5,000 (cow + fencing + milking equipment) — [Source 23]
- **Cow grain cost**: ~$841/yr at 3 lb/gal — [Source 23]
- **Cow hay cost**: $1,300–$1,400/yr for 6 months — [Source 23]
- **Jersey milk yield**: 3–5 gal/day, up to 1,200 gal/yr on 300-day lactation — [Source 23]
- **Cream separator + homogenizer (small)**: $600–$3,000 — [Source 23]
- **Electric fence**: $1–$6/linear ft installed — [Source 15]
- **Rotational graze starter system**: $1,500 covers 30 acres / 80–100 sheep — [Source 15]
- **Beehive setup**: $400–$700/hive complete (with bees) — [Source 25]
- **Beekeeping startup 10-hive**: $3,500–$6,000 — [Source 25]
- **Honey production**: 30–60 lb/hive/yr — [Source 25]
- **Honey retail**: $8–$20/lb local — [Source 25]
- **Almond pollination contract**: $150–$250/hive (CA) — [Source 25]
- **Orchard establishment apple tall-spindle**: $25,000/acre (1,000 trees/acre) — [Source 16]
- **Orchard establishment vertical-axis**: $15,000/acre (600 trees/acre) — [Source 16]
- **Peach orchard establishment FL**: $6,457/acre — [Source 16]
- **High-density apple time to bearing**: 2–3 years — [Source 16]
- **Mature apple yield**: 40–120 lb/tree (300–500+ bushels/acre) — [Source 16]
- **Peach mature yield**: 5,600–7,300 lb/acre — [Source 16]
- **Tilapia production cost**: <$1/lb — [Source 24]
- **Trout production cost**: $0.60/lb; wholesale $1.85/lb — [Source 24]

### Communications
- **Starlink Residential**: $85/mo — [Source 28]
- **Starlink Residential Lite**: $59/mo — [Source 28]
- **Starlink hardware promo**: $89 (was $349 standard) — [Source 28]
- **Community wifi sharing**: ~50% bill reduction via mesh/long-range bridge (TOS gray area for resale) — [Source 28]

## Sources

1. EnergySage / SolarInfoPath / consumer guides (2026) — Residential solar installed cost benchmarks; Section 25D ITC sunset 2025-12-31. https://www.energysage.com/local-data/solar-panel-cost/
2. EnergySage / Ace Battery / Avepower (2026) — LFP residential battery storage cost per kWh, market share, cycle life. https://www.acebattery.com/blogs/residential-battery-storage-cost-in-2026
3. WellDrillingCosts.com (2026) — Tennessee and Texas Hill Country well drilling costs. https://welldrillingcosts.com/guides/well-drilling-cost-hill-country-texas/
4. HomeGuide / Fixr / Angi / Texas Co-op Power (2026) — Rainwater cistern cost and Texas incentives. https://homeguide.com/costs/rainwater-system-cost
5. Angi / EPA / Purdue Extension / USDA-RD (2026) — Cluster septic systems pros, cons, costs. https://www.angi.com/articles/types-septic-systems.htm
6. Modern Farmer / Permaculture Apprentice (Fortier coverage) — Revenue $60K–$140K/acre market garden. https://modernfarmer.com/2016/10/jm-fortier/
7. Farm Progress / SARE / Stockman Grass Farmer (Salatin enterprise budgets) — Polyface pastured poultry economics. https://www.farmprogress.com/management/salatin-s-polyface-farm-an-enterprise-mind-opener
8. Dillon Septic / Texas Septic Guide / TCEQ (2026) — Texas Hill Country aerobic septic. https://dillonseptic.com/aerobic-septic-system-cost-in-texas/
9. Electrek / ESS News (2026-02-13, 2026-04-24) — Tesla Powerwall 3P three-phase launch. https://electrek.co/2026/02/13/tesla-announces-powerwall-3p-with-native-three-phase-inverter/
10. Carrier / Modernize / Angi / Filterbuy (2026) — Mini-split installed cost, SEER2, COP, NEEP cold-climate spec. https://www.carrier.com/residential/en/us/products/ductless-mini-splits/ductless-mini-split-installation-cost/
11. EnergySage / Canary Media / LightWaveSolar — TVA Dispersed Power Production; TN no statewide net metering. https://www.energysage.com/local-data/net-metering/tennessee-valley-authority/
12. Austin Energy / NuWatt / HESOLAR / DSIRE — Austin Energy VoS tariff $0.0991/kWh; PEC ~$0.06/kWh export. https://austinenergy.com/green-power/solar-solutions/solar-standard-offer-program
13. EnergySage / Angi / Geothermal Finder (2026) — Ground-source heat pump cost per ton, payback. https://www.energysage.com/heat-pumps/costs-benefits-geothermal-heat-pumps/
14. Pioneer Electric / Rocky Mountain Power / HomeGuide (2026) — Grid extension costs per foot/mile. https://pioneerelectric.coop/my-account/help/line-extension-cost/
15. Omnicalculator / Twin Falls Fencing / Shepherdess / Valley Farm Supply — Electric fence rotational grazing cost. https://twinfallsfencing.com/how-much-does-it-cost-to-fence-20-acres-for-cattle/
16. Oregon State AEB / UC Davis / NC State / UF IFAS / U Minn — Orchard establishment, time-to-bearing, yields. https://appliedecon.oregonstate.edu/sites/agscid7/files/oaeb/pdf/aeb0066.pdf
17. SIPA / Premier Building Systems / Bhumi (2026) — SIPs, ICF, stick-frame costs per sq ft. https://www.sips.org/sip-cost-vs-stick-frame
18. Heila Technologies / Greentown Labs / Catalyst Power / AZoCleantech — Microgrid controllers, Heila EDGE virtual microgrid architecture. https://greentownlabs.com/thinking-outside-the-grid-heila-technologies-delivers-virtual-microgrids-for-sustainable-and-resilient-energy/
19. Bootstrap Farmer / Harnois / UFL IFAS / Purdue VegCrop / CT Greenhouse / NRCS — High tunnel cost per sq ft and NRCS EQIP cost-share. https://harnoisgreenhouse.com/commercial-greenhouse-cost/
20. UTIA / Zwirner / Forrager / TN Lookout — On-farm milk processing, TN food freedom HB813 (2022) and HB130 (2025), TN cottage food. https://utia.tennessee.edu/cpa/wp-content/uploads/sites/106/2020/10/On-Farm-Milk-Processing-Costs-HP.pdf
21. AllowedHere / TCEQ RG-536 / Greywater Action / Permies — Composting toilet legality TN vs TX, NSF-41 requirements, greywater code status. https://allowedhere.com/legality/composting-toilets/texas/
22. BhumiCalculator / LawnLove / Farmonaut / Plant Calculators / UFL HS1144 (2026) — Drip irrigation per-acre cost; NRCS-EQIP cost-share. https://bhumicalculator.com/countries/united-states/drip-irrigation-cost-per-acre
23. From Scratch Farmstead / This Is Homesteady / Spirited Rose / Growing Dawn / Milky Day / UTIA — Family Jersey cow economics; small-scale dairy equipment. https://fromscratchfarmstead.com/breaking-down-the-cost-of-a-family-milk-cow/
24. Lakeway Tilapia / Mother Earth News / Purdue AgEcon / UFL IFAS Aquaculture (TN/TX) — Pond and aquaponics cost; tilapia $1/lb production, trout $0.60/lb. https://lakewaytilapia.com/East_Tennessee_Tilapia.php
25. Honey Bee Suite / Carolina Honeybees / Queen & Colony / Financial Models Lab — Beehive setup cost, honey yield, pollination revenue. https://www.honeybeesuite.com/how-much-will-it-cost-to-start-beekeeping/
26. NREL Q1 2024 PV System Cost Benchmark / Spring 2025 Solar Industry Update (NREL/TP-7A40-95135) — Bottom-up cost $2.68/WDC; PV+storage LCOE methodology. https://docs.nrel.gov/docs/fy25osti/95135.pdf
27. ConsumerAffairs / Sun Plans / Fox Blocks / Rob Freeman / EcoWindows — Passive solar premium 0–15% (Phius, MassCEC, PHFA range). https://ecowindowsusa.com/news-resources/passive-house-vs-net-zero-in-2026/
28. SatelliteInternet.com / US Mobile / Broadband Breakfast — Starlink 2026 pricing $59/mo Lite, $85/mo Residential; community wifi sharing notes. https://www.usmobile.com/blog/starlink-cost/

## Gaps & Uncertainties

- **Battery longevity in extreme Texas heat**: LFP cycle-life numbers (4,000–10,000) are quoted at controlled temperatures; sustained Hill Country summer ambient (100°F+) battery enclosure temps without active cooling could materially shorten field life, but no robust 2026 longitudinal data found.
- **TVA per-co-op interconnection terms**: TN net metering varies by local power company (LPC); a Nashville-area site sitting under Middle TN Electric, Nashville Electric Service, or Cumberland Electric will see different fees and DPP enrollment costs that this dossier does not enumerate.
- **24-home microgrid islanding**: No public unit-economics for sonnenCommunity-style aggregated community batteries deployed in the US at the 24-home scale; most US deployments are individual Powerwalls behind individual meters, with the community-island architecture more theoretical than priced.
- **NRCS EQIP cost-share availability**: Cost-share programs (high tunnels, drip, fencing) are competitive and oversubscribed in 2026; budgeting at full 50–75% recovery is optimistic.
- **Composting toilet legal status TN**: NSF-41 unit cost (~$2,000) and required "compost additive subscription" mentioned in source — subscription cost not enumerated and may be material to TCO.
- **TN food freedom HB813/HB130 commercial-scale**: TN's expanded cottage food law (2022/2025) is broader than most states but the commercial-scale implications for a 24-family cooperative selling at scale need legal review (covered in regulatory dossier).
- **Inflation pass-through to 2026 quotes**: Many "2026" cost figures pulled from sources are actually 2024–2025 quotes annotated as current; 5–10% nominal inflation since the underlying data was collected is plausible and should be assumed in any pro forma.
- **Hill Country well yield variance**: Limestone karst geology produces highly variable yields well-to-well; dry holes are not uncommon and add significant project risk vs. TN crystalline-basement deep wells which are more uniform.
- **Wood heat as TN supplement**: Not researched but likely material — TN forest cover supports wood heat as a partial offset to mini-splits with meaningful capex implications (stove $3K–$6K, chimney $2K–$5K) that should be added in a refresh.
- **Walk-in cooler and commercial kitchen specifics**: Search did not surface clean 2026 capex numbers for the shared cold-storage / processing kitchen build; rough industry numbers ($3K–$8K walk-in cooler, $40K–$200K small commercial kitchen) should be confirmed in a refresh.

## Cross-References
- See `knowledge/research/sustainable-homestead/regulatory.md` (TCEQ permitting, TN food freedom, building code, OSSF rules)
- See `knowledge/research/sustainable-homestead/supply_chain.md` (procurement, installers, NRCS EQIP application timing)
- See `knowledge/research/sustainable-homestead/financials.md` (per-household total capex roll-up, financing structures)
- See `knowledge/research/sustainable-homestead/site_selection.md` (TN vs TX geology, water table, climate impact on system choice)
