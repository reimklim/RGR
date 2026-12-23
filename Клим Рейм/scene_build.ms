-- scene_build.ms | UFO and cow night scene | target: 3ds Max 2009 | MAXScript only
(
	local outDir  = getFilenamePath (getThisScriptFilename())
	local logFile = createFile (outDir + "log.txt")
	local okFlag  = false

	try (
		resetMaxFile #noPrompt

		fn note msg = (
			format "%\n" (msg as string) to:logFile
			format "%\n" (msg as string)
		)

		fn nightMat nm col = (
			local m = StandardMaterial name:nm
			m.diffuse = col
			m.ambient = col
			m.specularLevel = 0
			m.glossiness = 0
			m.useSelfIllumColor = false
			m.selfIllumination = 100.0
			m
		)

		fn addSphere nm p r mat segs:16 = (
			local s = Sphere name:nm radius:r pos:p segments:segs
			s.material = mat
			s
		)

		fn addEllipsoid nm p r sx sy sz mat segs:20 = (
			local s = Sphere name:nm radius:r pos:[0,0,0] segments:segs
			s.scale = [sx, sy, sz]
			s.pos = p
			s.material = mat
			s
		)

		fn addBox nm p w l h mat = (
			local b = Box name:nm width:w length:l height:h pos:p
			b.material = mat
			b
		)

		fn addCyl nm p r h mat = (
			local c = Cylinder name:nm radius:r height:h pos:p
			c.material = mat
			c
		)

		fn addConeRotY nm p r1 r2 h deg mat = (
			local c = Cone name:nm radius1:r1 radius2:r2 height:h pos:[0,0,0]
			rotate c (angleaxis deg [0,1,0])
			c.pos = p
			c.material = mat
			c
		)

		fn addSphereP nm p r mat root segs:16 = (
			local s = addSphere nm p r mat segs:segs
			s.parent = root
			s
		)

		fn addEllipsoidP nm p r sx sy sz mat root segs:20 = (
			local s = addEllipsoid nm p r sx sy sz mat segs:segs
			s.parent = root
			s
		)

		fn addCylP nm p r h mat root = (
			local c = addCyl nm p r h mat
			c.parent = root
			c
		)

		fn addConeRotYP nm p r1 r2 h deg mat root = (
			local c = addConeRotY nm p r1 r2 h deg mat
			c.parent = root
			c
		)

		fn sampleKeys frames vals fr = (
			local res = vals[vals.count]
			if fr <= frames[1] then (
				res = vals[1]
			) else (
				if fr >= frames[frames.count] then (
					res = vals[vals.count]
				) else (
					local i = 1
					while i < frames.count and fr > frames[i + 1] do i += 1
					local a = frames[i]
					local b = frames[i + 1]
					local t = (fr - a) as float / (b - a) as float
					local s = t * t * (3.0 - 2.0 * t)
					res = vals[i] + (vals[i + 1] - vals[i]) * s
				)
			)
			res
		)

		note ("=== start " + (getLocalTime() as string))
		note ("out dir: " + outDir)

		animationRange = interval 0 100
		backgroundColor = color 10 16 38
		ambientColor = color 0 0 0

		-- Night materials: every surface is self-illuminated, no scene lights
		local mGround   = nightMat "m_ground" (color 22 56 40)
		local mGrass    = nightMat "m_grass_tuft" (color 55 118 70)
		local mFence    = nightMat "m_fence" (color 108 74 50)
		local mTrunk    = nightMat "m_trunk" (color 75 52 38)
		local mLeaf1    = nightMat "m_leaf1" (color 38 86 56)
		local mLeaf2    = nightMat "m_leaf2" (color 52 108 66)
		local mLeaf3    = nightMat "m_leaf3" (color 70 128 78)
		local mHay      = nightMat "m_hay" (color 165 136 68)
		local mHayTop   = nightMat "m_hay_top" (color 188 158 84)
		local mMoon     = nightMat "m_moon" (color 235 232 200)
		local mStar     = nightMat "m_star" (color 230 235 255)
		local mCowBody  = nightMat "m_cow_body" (color 198 206 224)
		local mCowSpot  = nightMat "m_cow_spot" (color 22 24 34)
		local mCowPink  = nightMat "m_cow_pink" (color 205 138 150)
		local mHoof     = nightMat "m_hoof" (color 48 40 40)
		local mHorn     = nightMat "m_horn" (color 210 198 155)
		local mEye      = nightMat "m_eye" (color 12 12 16)
		local mUfoHull  = nightMat "m_ufo_hull" (color 132 152 180)
		local mUfoDome  = nightMat "m_ufo_dome" (color 78 170 182)
		local mUfoLightY = nightMat "m_ufo_light_y" (color 255 226 92)
		local mUfoLightC = nightMat "m_ufo_light_c" (color 108 238 255)
		local mBeam     = nightMat "m_beam" (color 96 226 255)
		mBeam.opacity = 35.0
		mBeam.twoSided = true
		note "materials created"

		-- Ground and static night environment
		local ground = Plane name:"ground" width:460 length:360 pos:[0,0,0]
		ground.material = mGround

		local postXs = #(-84.0, -42.0, 0.0, 42.0, 84.0)
		for i = 1 to postXs.count do (
			addBox ("fence_post_" + (i as string)) [postXs[i], 78, 0] 3.4 3.4 10.0 mFence
		)
		addBox "fence_rail_top" [0, 76.5, 7.0] 172 2.2 2.2 mFence
		addBox "fence_rail_bot" [0, 76.5, 3.4] 172 2.2 2.2 mFence

		-- Three trees: left, right and one behind the fence
		addConeRotY "tree1_trunk" [-92, 56, 0] 3.2 2.0 16.0 0 mTrunk
		addSphere "tree1_crown1" [-92, 56, 23.0] 9.5 mLeaf1 segs:20
		addSphere "tree1_crown2" [-100, 55, 20.5] 5.5 mLeaf2 segs:16
		addSphere "tree1_crown3" [-84, 55, 21.0] 5.8 mLeaf3 segs:16

		addConeRotY "tree2_trunk" [100, 62, 0] 3.0 1.9 17.0 0 mTrunk
		addSphere "tree2_crown1" [100, 62, 24.0] 8.8 mLeaf2 segs:20
		addSphere "tree2_crown2" [108, 61, 21.2] 5.0 mLeaf1 segs:16
		addSphere "tree2_crown3" [92, 61, 21.8] 5.2 mLeaf3 segs:16

		addConeRotY "tree3_trunk" [-48, 94, 0] 2.4 1.5 12.0 0 mTrunk
		addSphere "tree3_crown1" [-48, 94, 16.5] 6.2 mLeaf3 segs:18
		addSphere "tree3_crown2" [-54, 94, 14.5] 3.8 mLeaf2 segs:14
		addSphere "tree3_crown3" [-42, 93.5, 15.0] 4.0 mLeaf1 segs:14

		-- Bushes
		addEllipsoid "bush1" [-118, 44, 2.2] 3.4 1.5 1.0 0.7 mLeaf2 segs:14
		addEllipsoid "bush2" [30, 60, 2.2] 3.2 1.5 1.0 0.7 mLeaf3 segs:14
		addEllipsoid "bush3" [118, 46, 2.2] 3.0 1.5 1.0 0.7 mLeaf1 segs:14

		-- Haystacks: two stacks with round bases and conical tops
		addCyl "haystack_r_base" [72, 42, 0] 7.0 5.5 mHay
		addConeRotY "haystack_r_top" [72, 42, 5.5] 7.0 1.3 5.5 0 mHayTop

		addCyl "haystack_l_base" [-62, 50, 0] 4.8 4.0 mHay
		addConeRotY "haystack_l_top" [-62, 50, 4.0] 4.8 1.0 4.2 0 mHayTop

		addSphere "moon" [78, 135, 68] 11.0 mMoon segs:24
		local starPos = #([-72, 140, 80], [-38, 145, 60], [-105, 135, 58], [18, 145, 82], [42, 140, 55])
		for i = 1 to starPos.count do (
			addSphere ("star_" + (i as string)) starPos[i] 1.1 mStar segs:8
		)

		-- Small grass tufts (left tuft is under the cow's muzzle when it grazes)
		addConeRotY "grass_l_1" [-14.4, -1.8, 0] 0.55 0.0 5.0 0 mGrass
		addConeRotY "grass_l_2" [-15.1, -2.4, 0] 0.50 0.0 4.5 0 mGrass
		addConeRotY "grass_l_3" [-13.6, -2.3, 0] 0.50 0.0 5.4 0 mGrass
		addConeRotY "grass_r_1" [32.5, 5.2, 0] 0.55 0.0 4.8 0 mGrass
		addConeRotY "grass_r_2" [33.3, 4.6, 0] 0.50 0.0 4.3 0 mGrass
		addConeRotY "grass_r_3" [31.7, 4.6, 0] 0.50 0.0 5.1 0 mGrass
		note "ground and environment created"

		-- Cow: root on the ground, all parts local to the root
		local cowRoot = Dummy pos:[0,0,0] name:"cow_root"
		addEllipsoidP "cow_body" [0, 0, 8.5] 5.5 1.65 0.9 1.05 mCowBody cowRoot segs:24
		addEllipsoidP "cow_spot1" [-2.8, -4.15, 10.4] 2.0 1.25 0.18 1.05 mCowSpot cowRoot segs:16
		addEllipsoidP "cow_spot2" [3.2, -4.35, 9.2] 1.8 1.0 0.18 0.9 mCowSpot cowRoot segs:16
		addEllipsoidP "cow_spot3" [0.5, -3.55, 12.2] 1.8 1.15 0.18 0.9 mCowSpot cowRoot segs:16
		addEllipsoidP "cow_udder" [3.4, 0, 2.4] 1.9 1.0 0.85 0.75 mCowPink cowRoot segs:16

		local legXs = #(-5.4, 5.4)
		local legYs = #(-2.9, 2.9)
		local legIdx = 1
		for lx in legXs do (
			for ly in legYs do (
				addCylP ("cow_leg_" + (legIdx as string)) [lx, ly, 0.6] 1.0 3.8 mCowBody cowRoot
				addCylP ("cow_hoof_" + (legIdx as string)) [lx, ly, 0.0] 1.15 0.9 mHoof cowRoot
				legIdx += 1
			)
		)

		addConeRotYP "cow_tail" [8.4, 0.6, 10.2] 0.9 0.35 8.0 130 mCowBody cowRoot
		addEllipsoidP "cow_tail_tip" [14.5, 0.6, 5.0] 1.1 0.85 0.8 1.4 mCowSpot cowRoot segs:14

		-- Head and neck are rigidly parented to cowRoot; grazing is baked per frame
		local cowNeck    = addEllipsoidP "cow_neck" [-9.0, 0, 11.2] 2.8 1.1 0.85 1.2 mCowBody cowRoot segs:16
		local cowHead    = addEllipsoidP "cow_head" [-12.6, 0, 11.8] 4.2 1.0 0.85 1.05 mCowBody cowRoot segs:20
		local cowMuzzle  = addEllipsoidP "cow_muzzle" [-16.4, -0.5, 10.4] 2.1 1.1 0.9 0.75 mCowPink cowRoot segs:16
		local cowNostrilL = addSphereP "cow_nostril_l" [-18.1, -1.45, 10.5] 0.38 mEye cowRoot segs:10
		local cowNostrilR = addSphereP "cow_nostril_r" [-18.1, -0.55, 10.5] 0.38 mEye cowRoot segs:10
		local cowEye     = addSphereP "cow_eye" [-13.0, -3.45, 12.6] 0.55 mEye cowRoot segs:12
		local cowEar     = addEllipsoidP "cow_ear" [-11.8, -2.4, 15.0] 1.4 0.9 0.55 1.2 mCowBody cowRoot segs:14
		local cowHorn    = addConeRotYP "cow_horn" [-12.6, -1.2, 15.4] 0.6 0.0 2.4 0 mHorn cowRoot
		local headParts = #(cowNeck, cowHead, cowMuzzle, cowNostrilL, cowNostrilR, cowEye, cowEar, cowHorn)
		local headBasePos = #()
		for hp in headParts do append headBasePos hp.pos
		local headPivot = [-7.5, 0, 11.5]
		note "cow created"

		-- UFO: root at saucer center, parts local
		local ufoRoot = Dummy pos:[0,0,0] name:"ufo_root"
		addEllipsoidP "ufo_hull" [0, 0, 0] 15.0 1.0 1.0 0.28 mUfoHull ufoRoot segs:24
		addEllipsoidP "ufo_dome_top" [0, 0, 3.0] 8.0 1.0 1.0 0.55 mUfoDome ufoRoot segs:20
		addEllipsoidP "ufo_dome_bottom" [0, 0, -2.6] 11.0 1.0 1.0 0.55 mUfoHull ufoRoot segs:20
		addCylP "ufo_mast" [0, 0, 6.8] 0.38 3.4 mUfoHull ufoRoot
		addSphereP "ufo_antenna_ball" [0, 0, 10.5] 1.0 mUfoLightY ufoRoot segs:12
		addSphereP "ufo_light_1" [-10.2, -10.9, 0.2] 1.25 mUfoLightY ufoRoot segs:12
		addSphereP "ufo_light_2" [-3.3, -14.4, 0.2] 1.15 mUfoLightC ufoRoot segs:12
		addSphereP "ufo_light_3" [3.3, -14.4, 0.2] 1.15 mUfoLightY ufoRoot segs:12
		addSphereP "ufo_light_4" [10.2, -10.9, 0.2] 1.25 mUfoLightC ufoRoot segs:12
		addSphereP "ufo_light_bottom" [0, 0, -8.4] 1.4 mUfoLightC ufoRoot segs:12
		note "ufo created"

		-- Tractor beam: inverted cone, pivot at the top under the saucer
		local beam = Cone name:"beam" radius1:6.5 radius2:16.5 height:38.0 pos:[0,0,0]
		rotate beam (angleaxis 180 [1,0,0])
		beam.pos = [0, 0, -8.0]
		beam.parent = ufoRoot
		beam.material = mBeam
		beam.scale = [1,1,0.001]
		note "beam created"

		-- Animation keys (sampled per frame with smoothstep to avoid overshoot)
		local ufoXFrames = #(0, 90, 100)
		local ufoXVals   = #(-2.5, -2.5, 50.0)
		local ufoZFrames = #(0, 16, 22, 28, 34, 90, 100)
		local ufoZVals   = #(76.0, 46.0, 47.0, 46.0, 46.0, 46.0, 72.0)
		local ufoRotFrames = #(0, 16, 64, 67, 70, 73, 76, 90, 100)
		local ufoRotVals   = #(0.0, 0.0, 0.0, 5.0, -5.0, 4.0, 0.0, 0.0, 0.0)

		local cowZFrames = #(0, 44, 64, 82, 90, 100)
		local cowZVals   = #(0.0, 0.0, 23.0, 23.0, 0.0, 0.0)
		local cowRotFrames = #(0, 44, 52, 58, 64, 67, 70, 73, 76, 82, 100)
		local cowRotVals   = #(0.0, 0.0, 6.0, -6.0, 0.0, 4.0, -4.0, 3.0, 0.0, 0.0, 0.0)

		local beamFrames = #(0, 24, 36, 76, 82, 100)
		local beamVals   = #(0.001, 0.001, 1.0, 1.0, 0.001, 0.001)

		-- Identical grazing animation: frames 0..20 and 90..110
		local dipFrames = #(0, 2, 10, 13, 20)
		local dipVals   = #(0.0, 0.0, -40.0, -40.0, 0.0)

		fn dipAngle fr = (
			local res = 0.0
			if fr <= 20 then (
				res = sampleKeys dipFrames dipVals fr
			) else (
				if fr >= 90 and fr <= 110 then (
					res = sampleKeys dipFrames dipVals (fr - 90)
				)
			)
			res
		)

		animate on (
			for fr = 0 to 110 do (
				local ux = sampleKeys ufoXFrames ufoXVals fr
				local uz = sampleKeys ufoZFrames ufoZVals fr
				local ur = sampleKeys ufoRotFrames ufoRotVals fr
				local cz = sampleKeys cowZFrames cowZVals fr
				local cr = sampleKeys cowRotFrames cowRotVals fr
				local bs = sampleKeys beamFrames beamVals fr
				at time fr (
					ufoRoot.pos = [ux, 0, uz]
					ufoRoot.rotation = eulerAngles 0 ur 0
					cowRoot.pos = [0, 0, cz]
					cowRoot.rotation = eulerAngles 0 cr 0
					beam.scale = [1, 1, bs]
				)
				if fr <= 20 or (fr >= 90 and fr <= 110) then (
					local th = dipAngle fr
					local ca = cos th
					local sa = sin th
					at time fr (
						for hi = 1 to headParts.count do (
							local hp = headParts[hi]
							local bp = headBasePos[hi]
							local dx = bp.x - headPivot.x
							local dz = bp.z - headPivot.z
							local nx = headPivot.x + dx * ca + dz * sa
							local nz = headPivot.z - dx * sa + dz * ca
							hp.rotation = eulerAngles 0 th 0
							hp.pos = [nx, bp.y, nz]
						)
					)
				)
			)
		)
		animationRange = interval 0 110
		note "animation keys created"

		-- Remove stale control frames from previous runs
		local oldFrames = getFiles (outDir + "frame_*.png")
		for oldName in oldFrames do deleteFile oldName
		if oldFrames.count > 0 do note ("removed old frames: " + (oldFrames.count as string))

		sliderTime = 0
		saveMaxFile (outDir + "scene_ufo_cow.max")
		note "saved scene_ufo_cow.max (before render)"

		-- Control renders from a temporary static overview camera (not saved in the scene)
		local tmpTarget = TargetObject pos:[0, 5, 25]
		local tmpCam = TargetCamera pos:[0, -265, 112] target:tmpTarget
		tmpCam.fov = 45
		local renderFrames = #(0, 10, 13, 20, 28, 36, 44, 54, 64, 70, 78, 84, 90, 100, 110)
		for i = 1 to renderFrames.count do (
			local rf = renderFrames[i]
			local fname = "frame_" + (formattedPrint rf format:"03d") + ".png"
			render camera:tmpCam frame:rf outputfile:(outDir + fname) outputwidth:960 outputheight:540 vfb:off
			note ("rendered " + fname)
		)
		delete tmpCam
		try (delete tmpTarget) catch ()
		note "temporary render camera removed"

		if cameras.count == 0 then (
			saveMaxFile (outDir + "scene_ufo_cow.max")
			note "saved scene_ufo_cow.max (after render)"
		) else (
			note "ERROR: camera still in scene, final save skipped"
		)
		okFlag = true
		note "DONE"
	)
	catch (
		local errMsg = getCurrentException() as string
		format "ERROR: %\n" errMsg to:logFile
		format "ERROR: %\n" errMsg
	)

	local okMsg = "ok=" + (okFlag as string)
	format "%\n" okMsg to:logFile
	format "%\n" okMsg
	close logFile
	okFlag
)
