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
			m.specularLevel = 8
			m.glossiness = 20
			m
		)

		fn addSphere nm p r mat segs:16 = (
			local s = Sphere name:nm radius:r pos:p segments:segs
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

		fn addCone nm p r1 r2 h mat = (
			local c = Cone name:nm radius1:r1 radius2:r2 height:h pos:p
			c.material = mat
			c
		)

		note ("=== start " + (getLocalTime() as string))
		note ("out dir: " + outDir)
		note "scene reset"

		animationRange = interval 0 100
		backgroundColor = color 165 205 235
		ambientColor = color 70 75 85

		-- Materials (StandardMaterial only, flat colors, no textures)
		local mGrass = makeMat "m_grass" (color 90 150 70)
		local mPath  = makeMat "m_path" (color 205 185 130)
		local mTrunk = makeMat "m_trunk" (color 110 75 45)
		local mLeaf1 = makeMat "m_leaf1" (color 55 130 55)
		local mLeaf2 = makeMat "m_leaf2" (color 85 160 65)
		local mKol   = makeMat "m_kolobok" (color 245 200 45)
		local mBlack = makeMat "m_black" (color 25 20 20)
		local mRed   = makeMat "m_red" (color 180 50 45)
		local mWhite = makeMat "m_white" (color 240 240 235)
		local mGray  = makeMat "m_wolf_gray" (color 125 130 140)
		local mGray2 = makeMat "m_wolf_light" (color 175 180 190)
		local mBrown = makeMat "m_bear_brown" (color 140 85 45)
		local mTan   = makeMat "m_tan" (color 215 175 130)
		local mOrange = makeMat "m_fox_orange" (color 235 120 35)
		local mPink  = makeMat "m_pink" (color 235 160 160)
		note "materials created"

		-- Ground and path
		local ground = Plane name:"ground" width:280 length:120 pos:[0,0,0]
		ground.material = mGrass
		local pathStrip = addBox "path" [0, 0, 0.05] 270 10 0.25 mPath
		note "ground and path created"

		-- Trees
		addCyl "tree1_trunk" [-80, 16, 0] 2.2 15 mTrunk
		addSphere "tree1_crown1" [-80, 16, 21] 7.5 mLeaf1 segs:20
		addSphere "tree1_crown2" [-84.5, 17, 17] 5.0 mLeaf2 segs:16
		addSphere "tree1_crown3" [-75.5, 15.5, 17.5] 5.0 mLeaf2 segs:16

		addCyl "tree2_trunk" [-12, 17, 0] 2.4 16 mTrunk
		addSphere "tree2_crown1" [-12, 17, 22] 7.5 mLeaf2 segs:20
		addSphere "tree2_crown2" [-16.5, 18, 18] 5.2 mLeaf1 segs:16
		addSphere "tree2_crown3" [-7.5, 16.5, 18.5] 5.2 mLeaf1 segs:16

		-- Small bushes on the far side
		local bush1 = addSphere "bush1" [-64, 14, 1.8] 3.0 mLeaf2 segs:12
		bush1.scale = [1.4, 1.0, 0.6]
		local bush2 = addSphere "bush2" [2, 14, 1.8] 3.0 mLeaf1 segs:12
		bush2.scale = [1.4, 1.0, 0.6]
		local bush3 = addSphere "bush3" [66, 14, 1.8] 3.0 mLeaf2 segs:12
		bush3.scale = [1.4, 1.0, 0.6]
		note "trees and bushes created"

		-- Hare at x=-45, y=10
		local hb = addSphere "hare_body" [-45, 10, 6.4] 5.5 mWhite segs:20
		hb.scale = [1.0, 0.9, 1.15]
		addSphere "hare_head" [-45, 8.5, 13.5] 3.8 mWhite segs:20
		local hearL = addCyl "hare_ear_l" [-47, 8.5, 15.5] 1.0 8.0 mWhite
		hearL.rotation = eulerAngles 0 -8 0
		local hearR = addCyl "hare_ear_r" [-43, 8.5, 15.5] 1.0 8.0 mWhite
		hearR.rotation = eulerAngles 0 8 0
		addSphere "hare_eye_l" [-46.3, 5.1, 14.3] 0.5 mBlack
		addSphere "hare_eye_r" [-43.7, 5.1, 14.3] 0.5 mBlack
		addSphere "hare_nose" [-45, 4.7, 13.0] 0.5 mPink
		local hfootL = addSphere "hare_foot_l" [-48, 8.7, 1.5] 2.0 mWhite
		hfootL.scale = [1.0, 1.4, 0.6]
		local hfootR = addSphere "hare_foot_r" [-42, 8.7, 1.5] 2.0 mWhite
		hfootR.scale = [1.0, 1.4, 0.6]
		note "hare created"

		-- Wolf at x=18, y=10.5
		local wb = addSphere "wolf_body" [18, 10.5, 6.5] 5.8 mGray segs:20
		wb.scale = [1.25, 0.85, 1.0]
		addSphere "wolf_head" [18, 9.5, 13.5] 3.8 mGray segs:20
		addCone "wolf_ear_l" [16.0, 9.5, 15.5] 1.4 0.0 4.0 mGray
		addCone "wolf_ear_r" [20.0, 9.5, 15.5] 1.4 0.0 4.0 mGray
		local wsn = addSphere "wolf_snout" [18, 5.8, 12.5] 1.8 mGray2
		wsn.scale = [1.0, 1.4, 0.8]
		addSphere "wolf_nose" [18, 3.4, 12.5] 0.65 mBlack
		addSphere "wolf_eye_l" [16.3, 6.2, 14.4] 0.45 mBlack
		addSphere "wolf_eye_r" [19.7, 6.2, 14.4] 0.45 mBlack
		local wtail = addCone "wolf_tail" [22.5, 11.5, 6.5] 1.8 0.4 9.0 mGray
		wtail.rotation = eulerAngles 0 70 0
		note "wolf created"

		-- Bear at x=48, y=12
		local bb = addSphere "bear_body" [48, 12, 8.5] 7.5 mBrown segs:20
		bb.scale = [1.1, 0.9, 1.1]
		addSphere "bear_head" [48, 10.5, 17.5] 4.8 mBrown segs:20
		addSphere "bear_ear_l" [44.8, 10.5, 21.8] 1.6 mBrown
		addSphere "bear_ear_r" [51.2, 10.5, 21.8] 1.6 mBrown
		local bmz = addSphere "bear_muzzle" [48, 6.4, 16.3] 2.0 mTan
		bmz.scale = [1.0, 1.0, 0.85]
		addSphere "bear_nose" [48, 4.6, 16.7] 0.7 mBlack
		addSphere "bear_eye_l" [46.2, 6.2, 18.6] 0.5 mBlack
		addSphere "bear_eye_r" [49.8, 6.2, 18.6] 0.5 mBlack
		note "bear created"

		-- Fox at x=84, y=10
		local fb = addSphere "fox_body" [84, 10, 7.2] 5.2 mOrange segs:20
		fb.scale = [0.85, 0.85, 1.35]
		local fch = addSphere "fox_chest" [84, 6.0, 9.0] 3.0 mWhite
		fch.scale = [0.65, 0.35, 1.15]
		local ftail = addCone "fox_tail" [88, 11.5, 5.0] 3.0 0.8 12.0 mOrange
		ftail.rotation = eulerAngles 0 60 0
		addSphere "fox_tail_tip" [98.3, 11.5, 11.0] 1.5 mWhite

		-- Fox head is parented to a dummy so it can nod
		local foxHead = Dummy pos:[0,0,0] name:"fox_head_root"
		local fhm = addSphere "fox_head_main" [0, 0, 0] 3.8 mOrange segs:20
		fhm.parent = foxHead
		local fheL = addCone "fox_head_ear_l" [-2.3, 0, 3.4] 1.4 0.0 4.0 mOrange
		fheL.parent = foxHead
		local fheR = addCone "fox_head_ear_r" [2.3, 0, 3.4] 1.4 0.0 4.0 mOrange
		fheR.parent = foxHead
		local fhs = addSphere "fox_head_snout" [0, -3.4, -0.9] 1.6 mWhite
		fhs.scale = [1.0, 1.35, 0.75]
		fhs.parent = foxHead
		local fhn = addSphere "fox_head_nose" [0, -5.5, -0.9] 0.5 mBlack
		fhn.parent = foxHead
		local fhel = addSphere "fox_head_eye_l" [-1.4, -3.2, 1.2] 0.45 mBlack
		fhel.parent = foxHead
		local fher = addSphere "fox_head_eye_r" [1.4, -3.2, 1.2] 0.45 mBlack
		fher.parent = foxHead
		foxHead.pos = [84, 8.8, 15.5]
		note "fox created"

		-- Kolobok: dummy root + sphere + face, all local parts parented at origin
		local kolRoot = Dummy pos:[0,0,0] name:"kolobok_root"
		local kolBody = addSphere "kolobok_body" [0, 0, 0] 6.0 mKol segs:24
		kolBody.parent = kolRoot
		local kEyeL = addSphere "kolobok_eye_l" [2.2, -5.25, 1.8] 0.8 mBlack
		kEyeL.parent = kolRoot
		local kEyeR = addSphere "kolobok_eye_r" [-2.2, -5.25, 1.8] 0.8 mBlack
		kEyeR.parent = kolRoot
		local kMouth = addSphere "kolobok_mouth" [0, -5.65, -1.6] 0.9 mRed
		kMouth.scale = [1.8, 0.5, 0.45]
		kMouth.parent = kolRoot
		kolRoot.pos = [-105, 0, 6.3]
		note "kolobok created"

		-- Camera and lights
		local camTarget = TargetObject pos:[-99, 0, 8]
		local camMain = TargetCamera pos:[-115, -54, 23] target:camTarget
		camMain.fov = 55
		local sunTarget = TargetObject pos:[0, 0, 10]
		local sun = TargetDirectionalLight pos:[-70, -110, 140] target:sunTarget
		sun.multiplier = 1.0
		local fill = OmniLight pos:[80, -110, 90]
		fill.multiplier = 0.45
		note "camera and lights created"

		-- Animation: keys 0..100
		local keyFrames = #(0, 10, 25, 35, 50, 68, 80)
		local keyX = #(-105.0, -80.0, -45.0, -14.0, 18.0, 48.0, 76.0)
		local xStart = -105.0
		local xEnd = 76.0
		local totalAngle = 1800.0

		animate on (
			for i = 1 to keyFrames.count do (
				local f = keyFrames[i]
				local x = keyX[i]
				local ang = ((x - xStart) / (xEnd - xStart)) * totalAngle
				at time f (
					kolRoot.pos = [x, 0, 6.3]
					kolRoot.rotation = eulerAngles 0 ang 0
					camMain.pos = [x - 10.0, -54.0, 23.0]
					camTarget.pos = [x + 6.0, 0, 8.0]
				)
			)
		)
		note "roll and camera keys created"

		-- Kolobok disappears inside the fox (frames 80..88)
		animate on (
			at time 80 (kolRoot.scale = [1, 1, 1])
			at time 88 (kolRoot.scale = [0.001, 0.001, 0.001])
		)
		note "kolobok scale keys created"

		-- Fox head nod (frames 74..84..92)
		animate on (
			at time 74 (foxHead.rotation = eulerAngles 0 0 0)
			at time 84 (foxHead.rotation = eulerAngles 24 0 0)
			at time 92 (foxHead.rotation = eulerAngles 0 0 0)
		)
		animationRange = interval 0 100
		note "fox head keys created"

		-- Save scene before rendering
		saveMaxFile (outDir + "scene_kolobok.max")
		note "saved scene_kolobok.max (before render)"

		-- Control renders
		local renderFrames = #(0, 12, 22, 30, 42, 58, 72, 82, 86, 100)
		for fr = 1 to renderFrames.count do (
			local rf = renderFrames[fr]
			local fname = "frame_" + (formattedPrint rf format:"03d") + ".png"
			render camera:camMain frame:rf outputfile:(outDir + fname) outputwidth:960 outputheight:540 vfb:off
			note ("rendered " + fname)
		)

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
