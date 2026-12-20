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

		note ("=== start " + (getLocalTime() as string))
		note ("out dir: " + outDir)
		note "scene reset"

		animationRange = interval 0 100
		backgroundColor = color 175 215 245
		ambientColor = color 95 95 105

		-- Materials (StandardMaterial only, flat colors, no textures)
		local mGrass = makeMat "m_grass" (color 105 165 80)
		local mPath  = makeMat "m_path" (color 215 190 140)
		local mTrunk = makeMat "m_trunk" (color 115 75 45)
		local mLeaf1 = makeMat "m_leaf1" (color 50 135 55)
		local mLeaf2 = makeMat "m_leaf2" (color 80 165 60)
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

		-- Ground and path
		local ground = Plane name:"ground" width:420 length:320 pos:[0,0,0]
		ground.material = mGrass
		local pathStrip = addBox "path" [0, 0, 0.05] 330 14 0.3 mPath
		note "ground and path created"

		-- Trees
		addCyl "tree1_trunk" [-84, 21, 0] 2.4 15 mTrunk
		addSphere "tree1_crown1" [-84, 21, 23] 9.0 mLeaf1 segs:24
		addSphere "tree1_crown2" [-90, 22, 18] 6.5 mLeaf2 segs:20
		addSphere "tree1_crown3" [-78, 20, 18.5] 6.5 mLeaf2 segs:20

		addCyl "tree2_trunk" [-10, 23, 0] 2.5 16 mTrunk
		addSphere "tree2_crown1" [-10, 23, 24] 9.0 mLeaf2 segs:24
		addSphere "tree2_crown2" [-16, 25, 19.5] 6.5 mLeaf1 segs:20
		addSphere "tree2_crown3" [-4, 22, 20] 6.5 mLeaf1 segs:20

		-- Small bushes on the far side
		local bush1 = addEllipsoid "bush1" [-66, 16, 2.0] 3.2 1.5 1.0 0.65 mLeaf2 segs:14
		local bush2 = addEllipsoid "bush2" [4, 17, 2.0] 3.2 1.5 1.0 0.65 mLeaf1 segs:14
		local bush3 = addEllipsoid "bush3" [66, 16, 2.0] 3.2 1.5 1.0 0.65 mLeaf2 segs:14
		note "trees and bushes created"

		-- Hare at x=-48, y=11
		addEllipsoid "hare_body" [-48, 11, 6.5] 4.8 1.0 0.9 1.35 mWhite segs:20
		addSphere "hare_head" [-48, 9.8, 14.4] 4.1 mWhite segs:20
		addEllipsoidRotY "hare_ear_l" [-50.0, 9.8, 21.0] 1.4 0.8 0.6 2.9 -12 mWhite segs:16
		addEllipsoidRotY "hare_ear_r" [-46.0, 9.8, 21.0] 1.4 0.8 0.6 2.9 12 mWhite segs:16
		addSphere "hare_eye_l" [-49.3, 6.0, 15.7] 0.55 mBlack segs:12
		addSphere "hare_eye_r" [-46.7, 6.0, 15.7] 0.55 mBlack segs:12
		addSphere "hare_nose" [-48, 5.75, 13.9] 0.45 mPink segs:12
		addEllipsoid "hare_arm_l" [-52.6, 10.3, 8.6] 1.4 0.8 0.8 1.6 mWhite segs:14
		addEllipsoid "hare_arm_r" [-43.4, 10.3, 8.6] 1.4 0.8 0.8 1.6 mWhite segs:14
		addEllipsoid "hare_foot_l" [-50.4, 9.0, 1.5] 2.0 1.0 1.6 0.7 mWhite segs:14
		addEllipsoid "hare_foot_r" [-45.6, 9.0, 1.5] 2.0 1.0 1.6 0.7 mWhite segs:14
		note "hare created"

		-- Wolf at x=18, y=11
		addEllipsoid "wolf_body" [18, 11, 7.8] 5.0 1.2 0.85 1.55 mGray segs:20
		addSphere "wolf_head" [18, 9.8, 17.0] 4.0 mGray segs:20
		addConeRotY "wolf_ear_l" [15.6, 9.8, 19.4] 1.6 0.0 4.8 -10 mGray
		addConeRotY "wolf_ear_r" [20.4, 9.8, 19.4] 1.6 0.0 4.8 10 mGray
		addEllipsoid "wolf_snout" [18, 5.9, 15.9] 1.9 1.0 1.35 0.8 mGray2 segs:16
		addSphere "wolf_nose" [18, 3.5, 15.9] 0.65 mBlack segs:12
		addSphere "wolf_eye_l" [16.2, 6.35, 17.9] 0.5 mBlack segs:12
		addSphere "wolf_eye_r" [19.8, 6.35, 17.9] 0.5 mBlack segs:12
		addConeRotY "wolf_tail" [21.8, 11.8, 8.5] 2.0 0.5 10.0 65 mGray
		addEllipsoid "wolf_arm_l" [12.6, 10.5, 9.8] 1.3 0.8 0.8 1.6 mGray segs:14
		addEllipsoid "wolf_arm_r" [23.4, 10.5, 9.8] 1.3 0.8 0.8 1.6 mGray segs:14
		addEllipsoid "wolf_foot_l" [15.6, 9.0, 1.4] 2.0 1.0 1.6 0.65 mGray segs:14
		addEllipsoid "wolf_foot_r" [20.4, 9.0, 1.4] 2.0 1.0 1.6 0.65 mGray segs:14
		note "wolf created"

		-- Bear at x=48, y=12
		addEllipsoid "bear_body" [48, 12, 8.2] 7.0 1.05 0.9 1.15 mBrown segs:24
		addSphere "bear_head" [48, 10.3, 17.5] 4.6 mBrown segs:20
		addSphere "bear_ear_l" [44.9, 10.5, 21.7] 1.7 mBrown segs:16
		addSphere "bear_ear_r" [51.1, 10.5, 21.7] 1.7 mBrown segs:16
		addEllipsoid "bear_ear_in_l" [44.9, 8.9, 21.7] 0.9 1.0 0.35 1.0 mTan segs:12
		addEllipsoid "bear_ear_in_r" [51.1, 8.9, 21.7] 0.9 1.0 0.35 1.0 mTan segs:12
		addEllipsoid "bear_muzzle" [48, 6.0, 16.5] 2.2 1.05 0.85 0.8 mTan segs:16
		addSphere "bear_nose" [48, 4.4, 16.8] 0.75 mBlack segs:12
		addSphere "bear_eye_l" [46.1, 6.4, 18.8] 0.5 mBlack segs:12
		addSphere "bear_eye_r" [49.9, 6.4, 18.8] 0.5 mBlack segs:12
		addEllipsoid "bear_arm_l" [40.7, 11.5, 11.0] 2.4 0.8 0.8 1.5 mBrown segs:16
		addEllipsoid "bear_arm_r" [55.3, 11.5, 11.0] 2.4 0.8 0.8 1.5 mBrown segs:16
		addEllipsoid "bear_foot_l" [44.3, 10.0, 1.6] 2.3 1.0 1.5 0.7 mBrown segs:16
		addEllipsoid "bear_foot_r" [51.7, 10.0, 1.6] 2.3 1.0 1.5 0.7 mBrown segs:16
		note "bear created"

		-- Fox at x=84, y=10
		addEllipsoid "fox_body" [84, 10, 7.0] 4.4 0.9 0.85 1.5 mOrange segs:20
		addEllipsoid "fox_chest" [84, 6.2, 9.4] 2.0 0.6 0.42 1.15 mWhite segs:16
		addConeRotY "fox_tail" [87.4, 11.4, 5.4] 3.0 1.1 13.0 52 mOrange
		addEllipsoid "fox_tail_tip" [97.4, 11.4, 13.1] 1.6 1.2 1.0 0.9 mWhite segs:16
		addEllipsoid "fox_foot_l" [81.9, 9.3, 1.2] 1.6 0.9 1.4 0.75 mOrange2 segs:14
		addEllipsoid "fox_foot_r" [86.1, 9.3, 1.2] 1.6 0.9 1.4 0.75 mOrange2 segs:14

		-- Fox head is parented to a dummy so it can nod
		local foxHead = Dummy pos:[0,0,0] name:"fox_head_root"
		local fhm = addSphere "fox_head_main" [0, 0, 0] 3.7 mOrange segs:20
		fhm.parent = foxHead
		local fheL = addConeRotY "fox_head_ear_l" [-2.1, 0, 3.2] 1.5 0.0 4.2 -8 mOrange
		fheL.parent = foxHead
		local fheR = addConeRotY "fox_head_ear_r" [2.1, 0, 3.2] 1.5 0.0 4.2 8 mOrange
		fheR.parent = foxHead
		local fhs = addEllipsoid "fox_head_snout" [0, -3.3, -0.9] 1.5 1.0 1.3 0.7 mWhite segs:16
		fhs.parent = foxHead
		local fhn = addSphere "fox_head_nose" [0, -5.35, -0.9] 0.55 mBlack segs:12
		fhn.parent = foxHead
		local fhel = addSphere "fox_head_eye_l" [-1.35, -3.05, 1.25] 0.45 mBlack segs:12
		fhel.parent = foxHead
		local fher = addSphere "fox_head_eye_r" [1.35, -3.05, 1.25] 0.45 mBlack segs:12
		fher.parent = foxHead
		foxHead.pos = [84, 8.8, 16.0]
		note "fox created"

		-- Kolobok: dummy root + sphere + face, all local parts parented at origin
		local kolRoot = Dummy pos:[0,0,0] name:"kolobok_root"
		local kolBody = addSphere "kolobok_body" [0, 0, 0] 6.0 mKol segs:24
		kolBody.parent = kolRoot
		local kEyeL = addSphere "kolobok_eye_l" [2.2, -5.25, 1.9] 0.85 mBlack segs:12
		kEyeL.parent = kolRoot
		local kEyeR = addSphere "kolobok_eye_r" [-2.2, -5.25, 1.9] 0.85 mBlack segs:12
		kEyeR.parent = kolRoot
		local kMouth = addEllipsoid "kolobok_mouth" [0, -5.55, -1.7] 0.9 1.9 0.55 0.5 mRed segs:12
		kMouth.parent = kolRoot
		kolRoot.pos = [-108, 0, 6.35]
		note "kolobok created"

		-- Camera and lights
		local camTarget = TargetObject pos:[-100, 0, 12]
		local camMain = TargetCamera pos:[-120, -105, 55] target:camTarget
		camMain.fov = 45
		local sunTarget = TargetObject pos:[0, 0, 10]
		local sun = TargetDirectionalLight pos:[-80, -130, 170] target:sunTarget
		sun.multiplier = 1.1
		local fill = OmniLight pos:[80, -140, 100]
		fill.multiplier = 0.5
		note "camera and lights created"

		-- Animation: keys 0..100
		local keyFrames = #(0, 9, 24, 35, 50, 68, 80)
		local keyX = #(-108.0, -84.0, -48.0, -12.0, 18.0, 48.0, 74.0)
		local xStart = -108.0
		local xEnd = 74.0
		local totalAngle = 1800.0

		animate on (
			for i = 1 to keyFrames.count do (
				local f = keyFrames[i]
				local x = keyX[i]
				local ang = ((x - xStart) / (xEnd - xStart)) * totalAngle
				at time f (
					kolRoot.rotation = eulerAngles 0 ang 0
					kolRoot.pos = [x, 0, 6.35]
					camMain.pos = [x - 12.0, -105.0, 55.0]
					camTarget.pos = [x + 8.0, 0.0, 12.0]
				)
			)
		)
		note "roll and camera keys created"

		-- Kolobok disappears inside the fox (frames 80..88)
		animate on (
			at time 80 (
				kolRoot.scale = [1, 1, 1]
				kolRoot.pos = [74, 0, 6.35]
			)
			at time 88 (
				kolRoot.scale = [0.001, 0.001, 0.001]
				kolRoot.pos = [74, 0, 6.35]
			)
		)
		note "kolobok scale keys created"

		-- Fox head nod toward Kolobok (frames 74..84..96)
		animate on (
			at time 74 (
				foxHead.rotation = eulerAngles 0 0 0
				foxHead.pos = [84, 8.8, 16.0]
			)
			at time 84 (
				foxHead.rotation = eulerAngles 24 -12 0
				foxHead.pos = [84, 8.8, 16.0]
			)
			at time 96 (
				foxHead.rotation = eulerAngles 0 0 0
				foxHead.pos = [84, 8.8, 16.0]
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

		-- Control renders
		local renderFrames = #(0, 9, 20, 24, 35, 50, 68, 78, 84, 100)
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
