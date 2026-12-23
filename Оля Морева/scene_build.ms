-- scene_build.ms | Kolobok fairy-tale scene | target: 3ds Max 2009 | MAXScript only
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

		fn makeMat nm col = (
			local m = StandardMaterial name:nm
			m.diffuse = col
			m.ambient = col
			m.specularLevel = 5
			m.glossiness = 15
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

		fn addEllipsoidRotY nm p r sx sy sz deg mat segs:20 = (
			local s = Sphere name:nm radius:r pos:[0,0,0] segments:segs
			s.scale = [sx, sy, sz]
			rotate s (angleaxis deg [0,1,0])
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

		fn addEllipsoidRotYP nm p r sx sy sz deg mat root segs:20 = (
			local s = addEllipsoidRotY nm p r sx sy sz deg mat segs:segs
			s.parent = root
			s
		)

		fn addConeRotYP nm p r1 r2 h deg mat root = (
			local c = addConeRotY nm p r1 r2 h deg mat
			c.parent = root
			c
		)

		note ("=== start " + (getLocalTime() as string))
		note ("out dir: " + outDir)
		note "scene reset"

		animationRange = interval 0 100
		backgroundColor = color 175 215 245
		ambientColor = color 105 105 115

		-- Materials (StandardMaterial only, flat colors, no textures)
		local mGrass = makeMat "m_grass" (color 105 165 80)
		local mPath  = makeMat "m_path" (color 215 190 140)
		local mTrunk = makeMat "m_trunk" (color 115 75 45)
		local mLeaf1 = makeMat "m_leaf1" (color 65 150 65)
		local mLeaf2 = makeMat "m_leaf2" (color 95 180 70)
		local mLeaf3 = makeMat "m_leaf3" (color 130 205 85)
		local mKol   = makeMat "m_kolobok" (color 250 205 45)
		local mBlack = makeMat "m_black" (color 20 20 20)
		local mRed   = makeMat "m_red" (color 190 55 50)
		local mWhite = makeMat "m_white" (color 248 248 242)
		local mGray  = makeMat "m_wolf_gray" (color 120 128 142)
		local mGray2 = makeMat "m_wolf_light" (color 185 190 200)
		local mBrown = makeMat "m_bear_brown" (color 150 90 50)
		local mTan   = makeMat "m_tan" (color 225 185 145)
		local mOrange = makeMat "m_fox_orange" (color 240 120 30)
		local mOrange2 = makeMat "m_fox_dark" (color 190 85 20)
		local mPink  = makeMat "m_pink" (color 245 165 170)
		note "materials created"

		-- Ground and path (fully matte, no moving specular spot)
		mGrass.specularLevel = 0
		mGrass.glossiness = 0
		mPath.specularLevel = 0
		mPath.glossiness = 0
		local ground = Plane name:"ground" width:420 length:320 pos:[0,0,0]
		ground.material = mGrass
		local pathStrip = addBox "path" [0, 0, 0.05] 330 14 0.3 mPath
		note "ground and path created"

		-- Trees: tapered trunks and lumpy crowns built from overlapping spheres
		addConeRotY "tree1_trunk" [-84, 21, 0] 2.8 1.8 15.0 0 mTrunk
		addSphere "tree1_crown1" [-84, 21, 22.5] 8.5 mLeaf1 segs:24
		addSphere "tree1_tuft1" [-92, 21, 21.5] 4.8 mLeaf2 segs:16
		addSphere "tree1_tuft2" [-76, 20, 21.0] 5.0 mLeaf2 segs:16
		addSphere "tree1_tuft3" [-86, 19, 27.5] 4.2 mLeaf3 segs:16
		addSphere "tree1_tuft4" [-80, 24, 27.5] 4.0 mLeaf3 segs:16
		addSphere "tree1_tuft5" [-89, 25, 17.5] 4.4 mLeaf2 segs:16
		addSphere "tree1_tuft6" [-78, 21, 16.5] 4.0 mLeaf3 segs:16

		addConeRotY "tree2_trunk" [-30, 24, 0] 2.9 1.9 16.0 0 mTrunk
		addSphere "tree2_crown1" [-30, 24, 23.0] 8.5 mLeaf2 segs:24
		addSphere "tree2_tuft1" [-38, 24, 22.0] 4.8 mLeaf1 segs:16
		addSphere "tree2_tuft2" [-22, 23, 21.5] 5.0 mLeaf1 segs:16
		addSphere "tree2_tuft3" [-32, 22, 28.0] 4.0 mLeaf3 segs:16
		addSphere "tree2_tuft4" [-26, 27, 28.0] 3.8 mLeaf3 segs:16
		addSphere "tree2_tuft5" [-35, 28, 18.5] 4.4 mLeaf1 segs:16
		addSphere "tree2_tuft6" [-24, 24, 17.5] 4.0 mLeaf3 segs:16

		-- Small bushes on the far side
		addEllipsoid "bush1" [-70, 16, 2.0] 3.2 1.5 1.0 0.65 mLeaf2 segs:14
		addEllipsoid "bush2" [20, 17, 2.0] 3.2 1.5 1.0 0.65 mLeaf1 segs:14
		addEllipsoid "bush3" [64, 16, 2.0] 3.2 1.5 1.0 0.65 mLeaf2 segs:14

		-- Big springy hiding bush for the fox (rooted at ground center)
		local hideBushRoot = Dummy pos:[0,0,0] name:"hide_bush_root"
		addEllipsoidP "hide_bush_main" [0, 0, 8.0] 7.6 1.0 0.9 1.0 mLeaf1 hideBushRoot segs:20
		addEllipsoidP "hide_bush_top" [-0.5, 0.2, 14.5] 5.2 1.0 0.95 0.95 mLeaf3 hideBushRoot segs:18
		addEllipsoidP "hide_bush_l" [-5.2, 0.8, 6.0] 4.5 1.0 0.9 0.95 mLeaf2 hideBushRoot segs:16
		addEllipsoidP "hide_bush_r" [5.0, -0.5, 6.3] 4.5 1.0 0.9 0.95 mLeaf2 hideBushRoot segs:16
		addEllipsoidP "hide_bush_top2" [2.8, 1.5, 12.0] 4.0 1.0 0.95 0.9 mLeaf2 hideBushRoot segs:16
		addEllipsoidP "hide_bush_front" [-2.8, -2.2, 10.0] 4.2 1.0 0.85 0.9 mLeaf3 hideBushRoot segs:16
		hideBushRoot.pos = [94, 10, 0]
		note "trees and bushes created"

		-- Hare: origin is ground center below the character
		local hareRoot = Dummy pos:[0,0,0] name:"hare_root"
		addEllipsoidP "hare_body" [0, 0, 6.5] 4.8 1.0 0.9 1.35 mWhite hareRoot segs:20
		addSphereP "hare_head" [0, -1.2, 14.4] 4.1 mWhite hareRoot segs:20
		addEllipsoidRotYP "hare_ear_l" [-2.0, -1.2, 21.0] 1.4 0.8 0.6 2.9 -12 mWhite hareRoot segs:16
		addEllipsoidRotYP "hare_ear_r" [2.0, -1.2, 21.0] 1.4 0.8 0.6 2.9 12 mWhite hareRoot segs:16
		addSphereP "hare_eye_l" [-1.3, -5.0, 15.7] 0.55 mBlack hareRoot segs:12
		addSphereP "hare_eye_r" [1.3, -5.0, 15.7] 0.55 mBlack hareRoot segs:12
		addSphereP "hare_nose" [0, -5.25, 13.9] 0.45 mPink hareRoot segs:12
		addEllipsoidP "hare_cheek_l" [-2.7, -4.2, 13.5] 0.9 1.0 0.35 0.75 mPink hareRoot segs:12
		addEllipsoidP "hare_cheek_r" [2.7, -4.2, 13.5] 0.9 1.0 0.35 0.75 mPink hareRoot segs:12
		addEllipsoidP "hare_arm_l" [-4.6, -0.7, 8.6] 1.4 0.8 0.8 1.6 mWhite hareRoot segs:14
		addEllipsoidP "hare_arm_r" [4.6, -0.7, 8.6] 1.4 0.8 0.8 1.6 mWhite hareRoot segs:14
		addEllipsoidP "hare_foot_l" [-2.4, -2.0, 1.5] 2.0 1.0 1.6 0.7 mWhite hareRoot segs:14
		addEllipsoidP "hare_foot_r" [2.4, -2.0, 1.5] 2.0 1.0 1.6 0.7 mWhite hareRoot segs:14
		hareRoot.pos = [-54, 11, 0]
		note "hare created"

		-- Wolf: origin is ground center below the character
		local wolfRoot = Dummy pos:[0,0,0] name:"wolf_root"
		addEllipsoidP "wolf_body" [0, 0, 7.8] 5.0 1.2 0.85 1.55 mGray wolfRoot segs:20
		addEllipsoidP "wolf_belly" [0, -3.7, 9.0] 2.4 0.75 0.45 1.35 mGray2 wolfRoot segs:16
		addSphereP "wolf_head" [0, -1.2, 17.0] 4.0 mGray wolfRoot segs:20
		addConeRotYP "wolf_ear_l" [-2.4, -1.2, 19.4] 1.6 0.0 4.8 -10 mGray wolfRoot
		addConeRotYP "wolf_ear_r" [2.4, -1.2, 19.4] 1.6 0.0 4.8 10 mGray wolfRoot
		addEllipsoidP "wolf_snout" [0, -5.1, 15.9] 1.9 1.0 1.35 0.8 mGray2 wolfRoot segs:16
		addSphereP "wolf_nose" [0, -7.5, 15.9] 0.65 mBlack wolfRoot segs:12
		addSphereP "wolf_eye_l" [-1.8, -4.65, 17.9] 0.5 mBlack wolfRoot segs:12
		addSphereP "wolf_eye_r" [1.8, -4.65, 17.9] 0.5 mBlack wolfRoot segs:12
		addConeRotYP "wolf_tail" [3.5, 2.2, 9.5] 2.2 0.4 9.5 125 mGray wolfRoot
		addEllipsoidP "wolf_arm_l" [-5.4, -0.5, 9.8] 1.3 0.8 0.8 1.6 mGray wolfRoot segs:14
		addEllipsoidP "wolf_arm_r" [5.4, -0.5, 9.8] 1.3 0.8 0.8 1.6 mGray wolfRoot segs:14
		addEllipsoidP "wolf_foot_l" [-2.4, -2.0, 1.4] 2.0 1.0 1.6 0.65 mGray wolfRoot segs:14
		addEllipsoidP "wolf_foot_r" [2.4, -2.0, 1.4] 2.0 1.0 1.6 0.65 mGray wolfRoot segs:14
		wolfRoot.pos = [-4, 11, 0]
		note "wolf created"

		-- Bear: origin is ground center below the character
		local bearRoot = Dummy pos:[0,0,0] name:"bear_root"
		addEllipsoidP "bear_body" [0, 0, 8.2] 7.0 1.05 0.9 1.15 mBrown bearRoot segs:24
		addSphereP "bear_head" [0, -1.7, 17.5] 4.6 mBrown bearRoot segs:20
		addSphereP "bear_ear_l" [-3.1, -1.5, 21.7] 1.7 mBrown bearRoot segs:16
		addSphereP "bear_ear_r" [3.1, -1.5, 21.7] 1.7 mBrown bearRoot segs:16
		addEllipsoidP "bear_ear_in_l" [-3.1, -3.1, 21.7] 0.9 1.0 0.35 1.0 mTan bearRoot segs:12
		addEllipsoidP "bear_ear_in_r" [3.1, -3.1, 21.7] 0.9 1.0 0.35 1.0 mTan bearRoot segs:12
		addEllipsoidP "bear_muzzle" [0, -6.0, 16.5] 2.2 1.05 0.85 0.8 mTan bearRoot segs:16
		addSphereP "bear_nose" [0, -7.6, 16.8] 0.75 mBlack bearRoot segs:12
		addSphereP "bear_eye_l" [-1.9, -5.6, 18.8] 0.5 mBlack bearRoot segs:12
		addSphereP "bear_eye_r" [1.9, -5.6, 18.8] 0.5 mBlack bearRoot segs:12
		addEllipsoidP "bear_arm_l" [-7.3, -0.5, 11.0] 2.4 0.8 0.8 1.5 mBrown bearRoot segs:16
		addEllipsoidP "bear_arm_r" [7.3, -0.5, 11.0] 2.4 0.8 0.8 1.5 mBrown bearRoot segs:16
		addEllipsoidP "bear_foot_l" [-3.7, -2.0, 1.6] 2.3 1.0 1.5 0.7 mBrown bearRoot segs:16
		addEllipsoidP "bear_foot_r" [3.7, -2.0, 1.6] 2.3 1.0 1.5 0.7 mBrown bearRoot segs:16
		bearRoot.pos = [42, 12, 0]
		note "bear created"

		-- Fox faces left (-X) from the start, toward the approaching Kolobok
		local foxRoot = Dummy pos:[0,0,0] name:"fox_root"
		addEllipsoidP "fox_body" [0, 0, 7.0] 4.4 0.9 0.85 1.5 mOrange foxRoot segs:20
		addEllipsoidP "fox_chest" [-3.8, 0, 9.4] 2.0 0.42 0.6 1.15 mWhite foxRoot segs:16
		addConeRotYP "fox_tail" [3.0, -1.2, 4.8] 3.2 1.2 13.0 55 mOrange foxRoot
		addEllipsoidP "fox_tail_tip" [13.4, -1.2, 12.1] 1.6 1.3 1.0 0.95 mWhite foxRoot segs:16
		addEllipsoidP "fox_foot_l" [-0.7, 2.1, 1.2] 1.6 1.4 0.9 0.75 mOrange2 foxRoot segs:14
		addEllipsoidP "fox_foot_r" [-0.7, -2.1, 1.2] 1.6 1.4 0.9 0.75 mOrange2 foxRoot segs:14

		local foxHead = Dummy pos:[0,0,0] name:"fox_head_root"
		addSphereP "fox_head_main" [0, 0, 0] 3.7 mOrange foxHead segs:20
		addConeRotYP "fox_head_ear_l" [-0.4, 1.6, 3.2] 1.5 0.0 4.2 0 mOrange foxHead
		addConeRotYP "fox_head_ear_r" [1.0, -1.6, 3.2] 1.5 0.0 4.2 0 mOrange foxHead
		addEllipsoidP "fox_head_snout" [-3.3, 0, -0.9] 1.5 1.3 1.0 0.7 mWhite foxHead segs:16
		addSphereP "fox_head_nose" [-5.35, 0, -0.9] 0.55 mBlack foxHead segs:12
		addSphereP "fox_head_eye_l" [-3.05, 1.35, 1.25] 0.45 mBlack foxHead segs:12
		addSphereP "fox_head_eye_r" [-3.05, -1.35, 1.25] 0.45 mBlack foxHead segs:12
		foxRoot.pos = [94, 10, -6]
		foxHead.pos = [92.8, 10, 10.0]
		note "fox created"

		-- Kolobok: dummy root + sphere + face, all local parts parented at origin
		local kolRoot = Dummy pos:[0,0,0] name:"kolobok_root"
		local kolBody = addSphereP "kolobok_body" [0, 0, 0] 6.0 mKol kolRoot segs:24
		addSphereP "kolobok_eye_l" [2.2, -5.25, 1.9] 0.85 mBlack kolRoot segs:12
		addSphereP "kolobok_eye_r" [-2.2, -5.25, 1.9] 0.85 mBlack kolRoot segs:12
		addEllipsoidP "kolobok_mouth" [0, -5.55, -1.7] 0.9 1.9 0.55 0.5 mRed kolRoot segs:12
		addEllipsoidP "kolobok_cheek_l" [3.4, -4.85, -0.2] 0.85 1.0 0.35 0.7 mPink kolRoot segs:12
		addEllipsoidP "kolobok_cheek_r" [-3.4, -4.85, -0.2] 0.85 1.0 0.35 0.7 mPink kolRoot segs:12
		kolRoot.pos = [-108, 0, 6.35]
		note "kolobok created"

		-- Lights (no camera object in the saved scene)
		local keyLight = OmniLight pos:[-60, -120, 170]
		keyLight.multiplier = 0.75
		keyLight.castShadows = false
		local fillLight = OmniLight pos:[100, -110, 140]
		fillLight.multiplier = 0.55
		fillLight.castShadows = false
		local backLight = OmniLight pos:[10, 80, 160]
		backLight.multiplier = 0.35
		backLight.castShadows = false
		note "camera and lights created"

		-- Kolobok roll: one key per frame 0..80 so rolling stays continuous
		local kFrames = #(0, 10, 22, 34, 46, 64, 80)
		local kX = #(-108.0, -84.0, -54.0, -26.0, -4.0, 42.0, 74.0)
		local xStart = -108.0
		local xEnd = 74.0
		local totalAngle = 1800.0

		animate on (
			for fr = 0 to 80 do (
				local x = xEnd
				for j = 1 to kFrames.count - 1 do (
					if fr >= kFrames[j] and fr <= kFrames[j + 1] do (
						local tt = (fr - kFrames[j]) as float / (kFrames[j + 1] - kFrames[j]) as float
						x = kX[j] + (kX[j + 1] - kX[j]) * tt
					)
				)
				local ang = ((x - xStart) / (xEnd - xStart)) * totalAngle
				at time fr (
					kolRoot.rotation = eulerAngles 0 (-ang) 0
					kolRoot.pos = [x, 0, 6.35]
				)
			)
		)
		note "roll keys created"

		-- Kolobok disappears inside the fox (frames 80..88)
		animate on (
			at time 80 (
				kolRoot.scale = [1, 1, 1]
				kolRoot.pos = [74, 0, 6.35]
			)
			at time 82 (
				kolRoot.scale = [0.85, 0.85, 0.85]
				kolRoot.pos = [74, 0, 6.35]
			)
			at time 84 (
				kolRoot.scale = [0.55, 0.55, 0.55]
				kolRoot.pos = [74, 0, 6.35]
			)
			at time 86 (
				kolRoot.scale = [0.2, 0.2, 0.2]
				kolRoot.pos = [74, 0, 6.35]
			)
			at time 88 (
				kolRoot.scale = [0.001, 0.001, 0.001]
				kolRoot.pos = [74, 0, 6.35]
			)
		)
		note "kolobok scale keys created"

		-- Hare jumps onto the road after Kolobok passes and looks after him
		animate on (
			at time 0 (
				hareRoot.rotation = eulerAngles 0 0 0
				hareRoot.pos = [-54, 11, 0]
			)
			at time 22 (
				hareRoot.rotation = eulerAngles 0 0 0
				hareRoot.pos = [-54, 11, 0]
			)
			at time 26 (
				hareRoot.rotation = eulerAngles 0 0 -45
				hareRoot.pos = [-52, 5.0, 5.0]
			)
			at time 30 (
				hareRoot.rotation = eulerAngles 0 0 -90
				hareRoot.pos = [-50, 2.0, 0]
			)
			at time 33 (
				hareRoot.rotation = eulerAngles 0 0 -90
				hareRoot.pos = [-50, 2.0, 1.2]
			)
			at time 36 (
				hareRoot.rotation = eulerAngles 0 0 -90
				hareRoot.pos = [-50, 2.0, 0]
			)
			at time 100 (
				hareRoot.rotation = eulerAngles 0 0 -90
				hareRoot.pos = [-50, 2.0, 0]
			)
		)
		note "hare keys created"

		-- Wolf jumps onto the road after Kolobok passes and looks after him
		animate on (
			at time 0 (
				wolfRoot.rotation = eulerAngles 0 0 0
				wolfRoot.pos = [-4, 11, 0]
			)
			at time 46 (
				wolfRoot.rotation = eulerAngles 0 0 0
				wolfRoot.pos = [-4, 11, 0]
			)
			at time 51 (
				wolfRoot.rotation = eulerAngles 0 0 -45
				wolfRoot.pos = [-2.5, 5.0, 5.5]
			)
			at time 56 (
				wolfRoot.rotation = eulerAngles 0 0 -90
				wolfRoot.pos = [0, 2.5, 0]
			)
			at time 59 (
				wolfRoot.rotation = eulerAngles 0 0 -90
				wolfRoot.pos = [0, 2.5, 1.3]
			)
			at time 62 (
				wolfRoot.rotation = eulerAngles 0 0 -90
				wolfRoot.pos = [0, 2.5, 0]
			)
			at time 100 (
				wolfRoot.rotation = eulerAngles 0 0 -90
				wolfRoot.pos = [0, 2.5, 0]
			)
		)
		note "wolf keys created"

		-- Bear jumps onto the road after Kolobok passes and looks after him
		animate on (
			at time 0 (
				bearRoot.rotation = eulerAngles 0 0 0
				bearRoot.pos = [42, 12, 0]
			)
			at time 64 (
				bearRoot.rotation = eulerAngles 0 0 0
				bearRoot.pos = [42, 12, 0]
			)
			at time 69 (
				bearRoot.rotation = eulerAngles 0 0 -45
				bearRoot.pos = [43.5, 6.5, 4.8]
			)
			at time 74 (
				bearRoot.rotation = eulerAngles 0 0 -90
				bearRoot.pos = [45, 4, 0]
			)
			at time 77 (
				bearRoot.rotation = eulerAngles 0 0 -90
				bearRoot.pos = [45, 4, 1.2]
			)
			at time 80 (
				bearRoot.rotation = eulerAngles 0 0 -90
				bearRoot.pos = [45, 4, 0]
			)
			at time 100 (
				bearRoot.rotation = eulerAngles 0 0 -90
				bearRoot.pos = [45, 4, 0]
			)
		)
		note "bear keys created"

		-- Fox hides inside the big bush, then jumps out onto the road
		local foxFrames = #(0, 60, 64, 68, 72, 100)
		local foxPos = #([94.0, 10.0, -6.0], [94.0, 10.0, -6.0], [90.5, 6.5, 8.5], [85.0, 2.8, 7.0], [82.0, 1.5, 0.0], [82.0, 1.5, 0.0])
		local foxScales = #(0.01, 0.01, 1.0, 1.0, 1.0, 1.0)
		animate on (
			for i = 1 to foxFrames.count do (
				local f = foxFrames[i]
				local p = foxPos[i]
				local sc = foxScales[i]
				at time f (
					foxRoot.scale = [sc, sc, sc]
					foxRoot.pos = p
					foxHead.scale = [sc, sc, sc]
					foxHead.rotation = eulerAngles 0 0 0
					foxHead.pos = p + [-1.2, 0.0, 16.0]
				)
			)
		)
		note "fox jump keys created"

		-- Hiding bush squashes before the jump, bursts open and wobbles back
		animate on (
			at time 0 (
				hideBushRoot.scale = [1, 1, 1]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 58 (
				hideBushRoot.scale = [1, 1, 1]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 61 (
				hideBushRoot.scale = [0.93, 0.93, 0.90]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 64 (
				hideBushRoot.scale = [1.16, 1.16, 1.12]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 67 (
				hideBushRoot.scale = [0.93, 0.93, 1.05]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 70 (
				hideBushRoot.scale = [1.07, 1.07, 0.97]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 73 (
				hideBushRoot.scale = [0.97, 0.97, 1.01]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 77 (
				hideBushRoot.scale = [1, 1, 1]
				hideBushRoot.pos = [94, 10, 0]
			)
			at time 100 (
				hideBushRoot.scale = [1, 1, 1]
				hideBushRoot.pos = [94, 10, 0]
			)
		)
		note "hiding bush keys created"

		-- Fox lunges, bites, chews, gulps and licks its lips
		animate on (
			at time 76 (
				foxHead.rotation = eulerAngles 0 0 0
				foxHead.pos = [80.8, 1.5, 16.0]
				foxRoot.scale = [1, 1, 1]
				foxRoot.pos = [82, 1.5, 0]
			)
			at time 79 (
				foxHead.rotation = eulerAngles 0 8 0
				foxHead.pos = [80.4, 1.5, 15.7]
			)
			at time 82 (
				foxHead.rotation = eulerAngles 0 36 0
				foxHead.pos = [78.4, 1.3, 13.6]
			)
			at time 85 (
				foxHead.rotation = eulerAngles 0 16 0
				foxHead.pos = [80.4, 1.4, 15.2]
			)
			at time 88 (
				foxHead.rotation = eulerAngles 0 12 8
				foxHead.pos = [80.8, 1.5, 15.7]
			)
			at time 91 (
				foxHead.rotation = eulerAngles 0 12 -8
				foxHead.pos = [80.8, 1.5, 15.7]
			)
			at time 94 (
				foxHead.rotation = eulerAngles 0 -8 0
				foxHead.pos = [80.8, 1.5, 16.4]
				foxRoot.scale = [1.14, 1.14, 0.9]
				foxRoot.pos = [82, 1.5, 0]
			)
			at time 97 (
				foxHead.rotation = eulerAngles 0 5 10
				foxHead.pos = [80.8, 1.5, 16.0]
				foxRoot.scale = [1, 1, 1]
				foxRoot.pos = [82, 1.5, 0]
			)
			at time 100 (
				foxHead.rotation = eulerAngles 0 0 0
				foxHead.pos = [80.8, 1.5, 16.0]
				foxRoot.scale = [1, 1, 1]
				foxRoot.pos = [82, 1.5, 0]
			)
		)
		animationRange = interval 0 100
		note "fox head keys created"

		-- Remove stale control frames from previous runs
		local oldFrames = getFiles (outDir + "frame_*.png")
		for oldName in oldFrames do deleteFile oldName
		if oldFrames.count > 0 do note ("removed old frames: " + (oldFrames.count as string))

		-- Save scene before rendering
		saveMaxFile (outDir + "scene_kolobok.max")
		note "saved scene_kolobok.max (before render)"

		-- Control renders from a temporary static overview camera (not saved in the scene)
		local tmpTarget = TargetObject pos:[-6, 10, 9]
		local tmpCam = TargetCamera pos:[-6, -260, 145] target:tmpTarget
		tmpCam.fov = 45
		local renderFrames = #(0, 10, 22, 27, 34, 46, 51, 56, 64, 67, 69, 73, 80, 82, 88, 100)
		for fr = 1 to renderFrames.count do (
			local rf = renderFrames[fr]
			local fname = "frame_" + (formattedPrint rf format:"03d") + ".png"
			render camera:tmpCam frame:rf outputfile:(outDir + fname) outputwidth:960 outputheight:540 vfb:off
			note ("rendered " + fname)
		)
		delete tmpCam
		try (delete tmpTarget) catch ()
		note "temporary render camera removed"

		saveMaxFile (outDir + "scene_kolobok.max")
		note "saved scene_kolobok.max (after render)"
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
