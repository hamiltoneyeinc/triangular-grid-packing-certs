import TriangularPackingCerts.Rup

namespace TriangularPackingCerts

open Std.Sat

set_option maxRecDepth 8192

-- Generated from shot23_R5.cnf and shot23_R5_v31.lrat.

private def shot23_R5ClauseChunk0 : Array (CNF.Clause Nat) := #[
  [(0, false), (147, false)],
  [(1, false), (148, false)],
  [(2, false), (149, false)],
  [(3, false), (150, false)],
  [(4, false), (151, false)],
  [(5, false), (152, false)],
  [(6, false), (153, false)],
  [(7, false), (154, false)],
  [(8, false), (155, false)],
  [(9, false), (156, false)],
  [(10, false), (157, false)],
  [(11, false), (158, false)],
  [(12, false), (159, false)],
  [(13, false), (160, false)],
  [(14, false), (161, false)],
  [(15, false), (162, false)],
  [(16, false), (163, false)],
  [(17, false), (164, false)],
  [(18, false), (165, false)],
  [(19, false), (166, false)],
  [(20, false), (167, false)],
  [(21, false), (168, false)],
  [(22, false), (169, false)],
  [(23, false), (170, false)],
  [(24, false), (171, false)],
  [(25, false), (172, false)],
  [(26, false), (173, false)],
  [(27, false), (174, false)],
  [(28, false), (175, false)],
  [(29, false), (176, false)],
  [(30, false), (177, false)],
  [(31, false), (178, false)],
  [(32, false), (179, false)],
  [(33, false), (180, false)],
  [(34, false), (181, false)],
  [(35, false), (182, false)],
  [(36, false), (183, false)],
  [(37, false), (184, false)],
  [(38, false), (185, false)],
  [(39, false), (186, false)],
  [(40, false), (187, false)],
  [(41, false), (188, false)],
  [(42, false), (189, false)],
  [(43, false), (190, false)],
  [(44, false), (191, false)],
  [(45, false), (192, false)],
  [(46, false), (193, false)],
  [(47, false), (194, false)],
  [(48, false), (195, false)],
  [(49, false), (196, false)],
  [(50, false), (197, false)],
  [(51, false), (198, false)],
  [(52, false), (199, false)],
  [(53, false), (200, false)],
  [(54, false), (201, false)],
  [(55, false), (202, false)],
  [(56, false), (203, false)],
  [(57, false), (204, false)],
  [(58, false), (205, false)],
  [(59, false), (206, false)],
  [(60, false), (207, false)],
  [(61, false), (208, false)],
  [(62, false), (209, false)],
  [(63, false), (210, false)]
]

private def shot23_R5ClauseChunk1 : Array (CNF.Clause Nat) := #[
  [(64, false), (211, false)],
  [(65, false), (212, false)],
  [(66, false), (213, false)],
  [(67, false), (214, false)],
  [(68, false), (215, false)],
  [(69, false), (216, false)],
  [(70, false), (217, false)],
  [(71, false), (218, false)],
  [(72, false), (219, false)],
  [(73, false), (220, false)],
  [(74, false), (221, false)],
  [(75, false), (222, false)],
  [(76, false), (223, false)],
  [(77, false), (224, false)],
  [(78, false), (225, false)],
  [(79, false), (226, false)],
  [(80, false), (227, false)],
  [(81, false), (228, false)],
  [(82, false), (229, false)],
  [(83, false), (230, false)],
  [(84, false), (231, false)],
  [(85, false), (232, false)],
  [(86, false), (233, false)],
  [(87, false), (234, false)],
  [(88, false), (235, false)],
  [(89, false), (236, false)],
  [(90, false), (237, false)],
  [(91, false), (238, false)],
  [(92, false), (239, false)],
  [(93, false), (240, false)],
  [(94, false), (241, false)],
  [(95, false), (242, false)],
  [(96, false), (243, false)],
  [(97, false), (244, false)],
  [(98, false), (245, false)],
  [(99, false), (246, false)],
  [(100, false), (247, false)],
  [(101, false), (248, false)],
  [(102, false), (249, false)],
  [(103, false), (250, false)],
  [(104, false), (251, false)],
  [(105, false), (252, false)],
  [(106, false), (253, false)],
  [(107, false), (254, false)],
  [(108, false), (255, false)],
  [(109, false), (256, false)],
  [(110, false), (257, false)],
  [(111, false), (258, false)],
  [(112, false), (259, false)],
  [(113, false), (260, false)],
  [(114, false), (261, false)],
  [(115, false), (262, false)],
  [(116, false), (263, false)],
  [(117, false), (264, false)],
  [(118, false), (265, false)],
  [(119, false), (266, false)],
  [(120, false), (267, false)],
  [(121, false), (268, false)],
  [(122, false), (269, false)],
  [(123, false), (270, false)],
  [(124, false), (271, false)],
  [(125, false), (272, false)],
  [(126, false), (273, false)],
  [(127, false), (274, false)]
]

private def shot23_R5ClauseChunk2 : Array (CNF.Clause Nat) := #[
  [(128, false), (275, false)],
  [(129, false), (276, false)],
  [(130, false), (277, false)],
  [(131, false), (278, false)],
  [(132, false), (279, false)],
  [(133, false), (280, false)],
  [(134, false), (281, false)],
  [(135, false), (282, false)],
  [(136, false), (283, false)],
  [(137, false), (284, false)],
  [(138, false), (285, false)],
  [(139, false), (286, false)],
  [(140, false), (287, false)],
  [(141, false), (288, false)],
  [(142, false), (289, false)],
  [(143, false), (290, false)],
  [(144, false), (291, false)],
  [(145, false), (292, false)],
  [(146, false), (293, false)],
  [(0, false), (1, false)],
  [(147, false), (148, false)],
  [(0, false), (2, false)],
  [(147, false), (149, false)],
  [(147, false), (150, false)],
  [(0, false), (8, false)],
  [(147, false), (155, false)],
  [(0, false), (9, false)],
  [(147, false), (156, false)],
  [(0, false), (10, false)],
  [(147, false), (157, false)],
  [(147, false), (158, false)],
  [(0, false), (17, false)],
  [(147, false), (164, false)],
  [(0, false), (18, false)],
  [(147, false), (165, false)],
  [(0, false), (19, false)],
  [(147, false), (166, false)],
  [(147, false), (167, false)],
  [(147, false), (174, false)],
  [(147, false), (175, false)],
  [(147, false), (176, false)],
  [(147, false), (177, false)],
  [(1, false), (2, false)],
  [(148, false), (149, false)],
  [(1, false), (3, false)],
  [(148, false), (150, false)],
  [(148, false), (151, false)],
  [(1, false), (8, false)],
  [(148, false), (155, false)],
  [(1, false), (9, false)],
  [(148, false), (156, false)],
  [(1, false), (10, false)],
  [(148, false), (157, false)],
  [(1, false), (11, false)],
  [(148, false), (158, false)],
  [(148, false), (159, false)],
  [(148, false), (164, false)],
  [(1, false), (18, false)],
  [(148, false), (165, false)],
  [(1, false), (19, false)],
  [(148, false), (166, false)],
  [(1, false), (20, false)],
  [(148, false), (167, false)],
  [(148, false), (168, false)]
]

private def shot23_R5ClauseChunk3 : Array (CNF.Clause Nat) := #[
  [(148, false), (175, false)],
  [(148, false), (176, false)],
  [(148, false), (177, false)],
  [(148, false), (178, false)],
  [(2, false), (3, false)],
  [(149, false), (150, false)],
  [(2, false), (4, false)],
  [(149, false), (151, false)],
  [(149, false), (152, false)],
  [(149, false), (155, false)],
  [(2, false), (9, false)],
  [(149, false), (156, false)],
  [(2, false), (10, false)],
  [(149, false), (157, false)],
  [(2, false), (11, false)],
  [(149, false), (158, false)],
  [(2, false), (12, false)],
  [(149, false), (159, false)],
  [(149, false), (160, false)],
  [(149, false), (165, false)],
  [(2, false), (19, false)],
  [(149, false), (166, false)],
  [(2, false), (20, false)],
  [(149, false), (167, false)],
  [(2, false), (21, false)],
  [(149, false), (168, false)],
  [(149, false), (169, false)],
  [(149, false), (176, false)],
  [(149, false), (177, false)],
  [(149, false), (178, false)],
  [(149, false), (179, false)],
  [(3, false), (4, false)],
  [(150, false), (151, false)],
  [(3, false), (5, false)],
  [(150, false), (152, false)],
  [(150, false), (153, false)],
  [(150, false), (156, false)],
  [(3, false), (10, false)],
  [(150, false), (157, false)],
  [(3, false), (11, false)],
  [(150, false), (158, false)],
  [(3, false), (12, false)],
  [(150, false), (159, false)],
  [(3, false), (13, false)],
  [(150, false), (160, false)],
  [(150, false), (161, false)],
  [(150, false), (166, false)],
  [(3, false), (20, false)],
  [(150, false), (167, false)],
  [(3, false), (21, false)],
  [(150, false), (168, false)],
  [(3, false), (22, false)],
  [(150, false), (169, false)],
  [(150, false), (170, false)],
  [(150, false), (177, false)],
  [(150, false), (178, false)],
  [(150, false), (179, false)],
  [(150, false), (180, false)],
  [(4, false), (5, false)],
  [(151, false), (152, false)],
  [(4, false), (6, false)],
  [(151, false), (153, false)],
  [(151, false), (154, false)],
  [(151, false), (157, false)]
]

private def shot23_R5ClauseChunk4 : Array (CNF.Clause Nat) := #[
  [(4, false), (11, false)],
  [(151, false), (158, false)],
  [(4, false), (12, false)],
  [(151, false), (159, false)],
  [(4, false), (13, false)],
  [(151, false), (160, false)],
  [(4, false), (14, false)],
  [(151, false), (161, false)],
  [(151, false), (162, false)],
  [(151, false), (167, false)],
  [(4, false), (21, false)],
  [(151, false), (168, false)],
  [(4, false), (22, false)],
  [(151, false), (169, false)],
  [(4, false), (23, false)],
  [(151, false), (170, false)],
  [(151, false), (171, false)],
  [(151, false), (178, false)],
  [(151, false), (179, false)],
  [(151, false), (180, false)],
  [(151, false), (181, false)],
  [(5, false), (6, false)],
  [(152, false), (153, false)],
  [(5, false), (7, false)],
  [(152, false), (154, false)],
  [(152, false), (158, false)],
  [(5, false), (12, false)],
  [(152, false), (159, false)],
  [(5, false), (13, false)],
  [(152, false), (160, false)],
  [(5, false), (14, false)],
  [(152, false), (161, false)],
  [(5, false), (15, false)],
  [(152, false), (162, false)],
  [(152, false), (163, false)],
  [(152, false), (168, false)],
  [(5, false), (22, false)],
  [(152, false), (169, false)],
  [(5, false), (23, false)],
  [(152, false), (170, false)],
  [(5, false), (24, false)],
  [(152, false), (171, false)],
  [(152, false), (172, false)],
  [(152, false), (179, false)],
  [(152, false), (180, false)],
  [(152, false), (181, false)],
  [(152, false), (182, false)],
  [(6, false), (7, false)],
  [(153, false), (154, false)],
  [(153, false), (159, false)],
  [(6, false), (13, false)],
  [(153, false), (160, false)],
  [(6, false), (14, false)],
  [(153, false), (161, false)],
  [(6, false), (15, false)],
  [(153, false), (162, false)],
  [(6, false), (16, false)],
  [(153, false), (163, false)],
  [(153, false), (169, false)],
  [(6, false), (23, false)],
  [(153, false), (170, false)],
  [(6, false), (24, false)],
  [(153, false), (171, false)],
  [(6, false), (25, false)]
]

private def shot23_R5ClauseChunk5 : Array (CNF.Clause Nat) := #[
  [(153, false), (172, false)],
  [(153, false), (173, false)],
  [(153, false), (180, false)],
  [(153, false), (181, false)],
  [(153, false), (182, false)],
  [(153, false), (183, false)],
  [(154, false), (160, false)],
  [(7, false), (14, false)],
  [(154, false), (161, false)],
  [(7, false), (15, false)],
  [(154, false), (162, false)],
  [(7, false), (16, false)],
  [(154, false), (163, false)],
  [(154, false), (170, false)],
  [(7, false), (24, false)],
  [(154, false), (171, false)],
  [(7, false), (25, false)],
  [(154, false), (172, false)],
  [(7, false), (26, false)],
  [(154, false), (173, false)],
  [(154, false), (181, false)],
  [(154, false), (182, false)],
  [(154, false), (183, false)],
  [(154, false), (184, false)],
  [(8, false), (9, false)],
  [(155, false), (156, false)],
  [(8, false), (10, false)],
  [(155, false), (157, false)],
  [(155, false), (158, false)],
  [(8, false), (17, false)],
  [(155, false), (164, false)],
  [(8, false), (18, false)],
  [(155, false), (165, false)],
  [(8, false), (19, false)],
  [(155, false), (166, false)],
  [(155, false), (167, false)],
  [(8, false), (27, false)],
  [(155, false), (174, false)],
  [(8, false), (28, false)],
  [(155, false), (175, false)],
  [(8, false), (29, false)],
  [(155, false), (176, false)],
  [(155, false), (177, false)],
  [(155, false), (185, false)],
  [(155, false), (186, false)],
  [(155, false), (187, false)],
  [(155, false), (188, false)],
  [(9, false), (10, false)],
  [(156, false), (157, false)],
  [(9, false), (11, false)],
  [(156, false), (158, false)],
  [(156, false), (159, false)],
  [(9, false), (17, false)],
  [(156, false), (164, false)],
  [(9, false), (18, false)],
  [(156, false), (165, false)],
  [(9, false), (19, false)],
  [(156, false), (166, false)],
  [(9, false), (20, false)],
  [(156, false), (167, false)],
  [(156, false), (168, false)],
  [(156, false), (174, false)],
  [(9, false), (28, false)],
  [(156, false), (175, false)]
]

private def shot23_R5ClauseChunk6 : Array (CNF.Clause Nat) := #[
  [(9, false), (29, false)],
  [(156, false), (176, false)],
  [(9, false), (30, false)],
  [(156, false), (177, false)],
  [(156, false), (178, false)],
  [(156, false), (186, false)],
  [(156, false), (187, false)],
  [(156, false), (188, false)],
  [(156, false), (189, false)],
  [(10, false), (11, false)],
  [(157, false), (158, false)],
  [(10, false), (12, false)],
  [(157, false), (159, false)],
  [(157, false), (160, false)],
  [(157, false), (164, false)],
  [(10, false), (18, false)],
  [(157, false), (165, false)],
  [(10, false), (19, false)],
  [(157, false), (166, false)],
  [(10, false), (20, false)],
  [(157, false), (167, false)],
  [(10, false), (21, false)],
  [(157, false), (168, false)],
  [(157, false), (169, false)],
  [(157, false), (175, false)],
  [(10, false), (29, false)],
  [(157, false), (176, false)],
  [(10, false), (30, false)],
  [(157, false), (177, false)],
  [(10, false), (31, false)],
  [(157, false), (178, false)],
  [(157, false), (179, false)],
  [(157, false), (187, false)],
  [(157, false), (188, false)],
  [(157, false), (189, false)],
  [(157, false), (190, false)],
  [(11, false), (12, false)],
  [(158, false), (159, false)],
  [(11, false), (13, false)],
  [(158, false), (160, false)],
  [(158, false), (161, false)],
  [(158, false), (165, false)],
  [(11, false), (19, false)],
  [(158, false), (166, false)],
  [(11, false), (20, false)],
  [(158, false), (167, false)],
  [(11, false), (21, false)],
  [(158, false), (168, false)],
  [(11, false), (22, false)],
  [(158, false), (169, false)],
  [(158, false), (170, false)],
  [(158, false), (176, false)],
  [(11, false), (30, false)],
  [(158, false), (177, false)],
  [(11, false), (31, false)],
  [(158, false), (178, false)],
  [(11, false), (32, false)],
  [(158, false), (179, false)],
  [(158, false), (180, false)],
  [(158, false), (188, false)],
  [(158, false), (189, false)],
  [(158, false), (190, false)],
  [(158, false), (191, false)],
  [(12, false), (13, false)]
]

private def shot23_R5ClauseChunk7 : Array (CNF.Clause Nat) := #[
  [(159, false), (160, false)],
  [(12, false), (14, false)],
  [(159, false), (161, false)],
  [(159, false), (162, false)],
  [(159, false), (166, false)],
  [(12, false), (20, false)],
  [(159, false), (167, false)],
  [(12, false), (21, false)],
  [(159, false), (168, false)],
  [(12, false), (22, false)],
  [(159, false), (169, false)],
  [(12, false), (23, false)],
  [(159, false), (170, false)],
  [(159, false), (171, false)],
  [(159, false), (177, false)],
  [(12, false), (31, false)],
  [(159, false), (178, false)],
  [(12, false), (32, false)],
  [(159, false), (179, false)],
  [(12, false), (33, false)],
  [(159, false), (180, false)],
  [(159, false), (181, false)],
  [(159, false), (189, false)],
  [(159, false), (190, false)],
  [(159, false), (191, false)],
  [(159, false), (192, false)],
  [(13, false), (14, false)],
  [(160, false), (161, false)],
  [(13, false), (15, false)],
  [(160, false), (162, false)],
  [(160, false), (163, false)],
  [(160, false), (167, false)],
  [(13, false), (21, false)],
  [(160, false), (168, false)],
  [(13, false), (22, false)],
  [(160, false), (169, false)],
  [(13, false), (23, false)],
  [(160, false), (170, false)],
  [(13, false), (24, false)],
  [(160, false), (171, false)],
  [(160, false), (172, false)],
  [(160, false), (178, false)],
  [(13, false), (32, false)],
  [(160, false), (179, false)],
  [(13, false), (33, false)],
  [(160, false), (180, false)],
  [(13, false), (34, false)],
  [(160, false), (181, false)],
  [(160, false), (182, false)],
  [(160, false), (190, false)],
  [(160, false), (191, false)],
  [(160, false), (192, false)],
  [(160, false), (193, false)],
  [(14, false), (15, false)],
  [(161, false), (162, false)],
  [(14, false), (16, false)],
  [(161, false), (163, false)],
  [(161, false), (168, false)],
  [(14, false), (22, false)],
  [(161, false), (169, false)],
  [(14, false), (23, false)],
  [(161, false), (170, false)],
  [(14, false), (24, false)],
  [(161, false), (171, false)]
]

private def shot23_R5ClauseChunk8 : Array (CNF.Clause Nat) := #[
  [(14, false), (25, false)],
  [(161, false), (172, false)],
  [(161, false), (173, false)],
  [(161, false), (179, false)],
  [(14, false), (33, false)],
  [(161, false), (180, false)],
  [(14, false), (34, false)],
  [(161, false), (181, false)],
  [(14, false), (35, false)],
  [(161, false), (182, false)],
  [(161, false), (183, false)],
  [(161, false), (191, false)],
  [(161, false), (192, false)],
  [(161, false), (193, false)],
  [(161, false), (194, false)],
  [(15, false), (16, false)],
  [(162, false), (163, false)],
  [(162, false), (169, false)],
  [(15, false), (23, false)],
  [(162, false), (170, false)],
  [(15, false), (24, false)],
  [(162, false), (171, false)],
  [(15, false), (25, false)],
  [(162, false), (172, false)],
  [(15, false), (26, false)],
  [(162, false), (173, false)],
  [(162, false), (180, false)],
  [(15, false), (34, false)],
  [(162, false), (181, false)],
  [(15, false), (35, false)],
  [(162, false), (182, false)],
  [(15, false), (36, false)],
  [(162, false), (183, false)],
  [(162, false), (184, false)],
  [(162, false), (192, false)],
  [(162, false), (193, false)],
  [(162, false), (194, false)],
  [(162, false), (195, false)],
  [(163, false), (170, false)],
  [(16, false), (24, false)],
  [(163, false), (171, false)],
  [(16, false), (25, false)],
  [(163, false), (172, false)],
  [(16, false), (26, false)],
  [(163, false), (173, false)],
  [(163, false), (181, false)],
  [(16, false), (35, false)],
  [(163, false), (182, false)],
  [(16, false), (36, false)],
  [(163, false), (183, false)],
  [(16, false), (37, false)],
  [(163, false), (184, false)],
  [(163, false), (193, false)],
  [(163, false), (194, false)],
  [(163, false), (195, false)],
  [(163, false), (196, false)],
  [(17, false), (18, false)],
  [(164, false), (165, false)],
  [(17, false), (19, false)],
  [(164, false), (166, false)],
  [(164, false), (167, false)],
  [(17, false), (27, false)],
  [(164, false), (174, false)],
  [(17, false), (28, false)]
]

private def shot23_R5ClauseChunk9 : Array (CNF.Clause Nat) := #[
  [(164, false), (175, false)],
  [(17, false), (29, false)],
  [(164, false), (176, false)],
  [(164, false), (177, false)],
  [(17, false), (38, false)],
  [(164, false), (185, false)],
  [(17, false), (39, false)],
  [(164, false), (186, false)],
  [(17, false), (40, false)],
  [(164, false), (187, false)],
  [(164, false), (188, false)],
  [(164, false), (197, false)],
  [(164, false), (198, false)],
  [(164, false), (199, false)],
  [(164, false), (200, false)],
  [(18, false), (19, false)],
  [(165, false), (166, false)],
  [(18, false), (20, false)],
  [(165, false), (167, false)],
  [(165, false), (168, false)],
  [(18, false), (27, false)],
  [(165, false), (174, false)],
  [(18, false), (28, false)],
  [(165, false), (175, false)],
  [(18, false), (29, false)],
  [(165, false), (176, false)],
  [(18, false), (30, false)],
  [(165, false), (177, false)],
  [(165, false), (178, false)],
  [(165, false), (185, false)],
  [(18, false), (39, false)],
  [(165, false), (186, false)],
  [(18, false), (40, false)],
  [(165, false), (187, false)],
  [(18, false), (41, false)],
  [(165, false), (188, false)],
  [(165, false), (189, false)],
  [(165, false), (198, false)],
  [(165, false), (199, false)],
  [(165, false), (200, false)],
  [(165, false), (201, false)],
  [(19, false), (20, false)],
  [(166, false), (167, false)],
  [(19, false), (21, false)],
  [(166, false), (168, false)],
  [(166, false), (169, false)],
  [(166, false), (174, false)],
  [(19, false), (28, false)],
  [(166, false), (175, false)],
  [(19, false), (29, false)],
  [(166, false), (176, false)],
  [(19, false), (30, false)],
  [(166, false), (177, false)],
  [(19, false), (31, false)],
  [(166, false), (178, false)],
  [(166, false), (179, false)],
  [(166, false), (186, false)],
  [(19, false), (40, false)],
  [(166, false), (187, false)],
  [(19, false), (41, false)],
  [(166, false), (188, false)],
  [(19, false), (42, false)],
  [(166, false), (189, false)],
  [(166, false), (190, false)]
]

private def shot23_R5ClauseChunk10 : Array (CNF.Clause Nat) := #[
  [(166, false), (199, false)],
  [(166, false), (200, false)],
  [(166, false), (201, false)],
  [(166, false), (202, false)],
  [(20, false), (21, false)],
  [(167, false), (168, false)],
  [(20, false), (22, false)],
  [(167, false), (169, false)],
  [(167, false), (170, false)],
  [(167, false), (175, false)],
  [(20, false), (29, false)],
  [(167, false), (176, false)],
  [(20, false), (30, false)],
  [(167, false), (177, false)],
  [(20, false), (31, false)],
  [(167, false), (178, false)],
  [(20, false), (32, false)],
  [(167, false), (179, false)],
  [(167, false), (180, false)],
  [(167, false), (187, false)],
  [(20, false), (41, false)],
  [(167, false), (188, false)],
  [(20, false), (42, false)],
  [(167, false), (189, false)],
  [(20, false), (43, false)],
  [(167, false), (190, false)],
  [(167, false), (191, false)],
  [(167, false), (200, false)],
  [(167, false), (201, false)],
  [(167, false), (202, false)],
  [(167, false), (203, false)],
  [(21, false), (22, false)],
  [(168, false), (169, false)],
  [(21, false), (23, false)],
  [(168, false), (170, false)],
  [(168, false), (171, false)],
  [(168, false), (176, false)],
  [(21, false), (30, false)],
  [(168, false), (177, false)],
  [(21, false), (31, false)],
  [(168, false), (178, false)],
  [(21, false), (32, false)],
  [(168, false), (179, false)],
  [(21, false), (33, false)],
  [(168, false), (180, false)],
  [(168, false), (181, false)],
  [(168, false), (188, false)],
  [(21, false), (42, false)],
  [(168, false), (189, false)],
  [(21, false), (43, false)],
  [(168, false), (190, false)],
  [(21, false), (44, false)],
  [(168, false), (191, false)],
  [(168, false), (192, false)],
  [(168, false), (201, false)],
  [(168, false), (202, false)],
  [(168, false), (203, false)],
  [(168, false), (204, false)],
  [(22, false), (23, false)],
  [(169, false), (170, false)],
  [(22, false), (24, false)],
  [(169, false), (171, false)],
  [(169, false), (172, false)],
  [(169, false), (177, false)]
]

private def shot23_R5ClauseChunk11 : Array (CNF.Clause Nat) := #[
  [(22, false), (31, false)],
  [(169, false), (178, false)],
  [(22, false), (32, false)],
  [(169, false), (179, false)],
  [(22, false), (33, false)],
  [(169, false), (180, false)],
  [(22, false), (34, false)],
  [(169, false), (181, false)],
  [(169, false), (182, false)],
  [(169, false), (189, false)],
  [(22, false), (43, false)],
  [(169, false), (190, false)],
  [(22, false), (44, false)],
  [(169, false), (191, false)],
  [(22, false), (45, false)],
  [(169, false), (192, false)],
  [(169, false), (193, false)],
  [(169, false), (202, false)],
  [(169, false), (203, false)],
  [(169, false), (204, false)],
  [(169, false), (205, false)],
  [(23, false), (24, false)],
  [(170, false), (171, false)],
  [(23, false), (25, false)],
  [(170, false), (172, false)],
  [(170, false), (173, false)],
  [(170, false), (178, false)],
  [(23, false), (32, false)],
  [(170, false), (179, false)],
  [(23, false), (33, false)],
  [(170, false), (180, false)],
  [(23, false), (34, false)],
  [(170, false), (181, false)],
  [(23, false), (35, false)],
  [(170, false), (182, false)],
  [(170, false), (183, false)],
  [(170, false), (190, false)],
  [(23, false), (44, false)],
  [(170, false), (191, false)],
  [(23, false), (45, false)],
  [(170, false), (192, false)],
  [(23, false), (46, false)],
  [(170, false), (193, false)],
  [(170, false), (194, false)],
  [(170, false), (203, false)],
  [(170, false), (204, false)],
  [(170, false), (205, false)],
  [(170, false), (206, false)],
  [(24, false), (25, false)],
  [(171, false), (172, false)],
  [(24, false), (26, false)],
  [(171, false), (173, false)],
  [(171, false), (179, false)],
  [(24, false), (33, false)],
  [(171, false), (180, false)],
  [(24, false), (34, false)],
  [(171, false), (181, false)],
  [(24, false), (35, false)],
  [(171, false), (182, false)],
  [(24, false), (36, false)],
  [(171, false), (183, false)],
  [(171, false), (184, false)],
  [(171, false), (191, false)],
  [(24, false), (45, false)]
]

private def shot23_R5ClauseChunk12 : Array (CNF.Clause Nat) := #[
  [(171, false), (192, false)],
  [(24, false), (46, false)],
  [(171, false), (193, false)],
  [(24, false), (47, false)],
  [(171, false), (194, false)],
  [(171, false), (195, false)],
  [(171, false), (204, false)],
  [(171, false), (205, false)],
  [(171, false), (206, false)],
  [(171, false), (207, false)],
  [(25, false), (26, false)],
  [(172, false), (173, false)],
  [(172, false), (180, false)],
  [(25, false), (34, false)],
  [(172, false), (181, false)],
  [(25, false), (35, false)],
  [(172, false), (182, false)],
  [(25, false), (36, false)],
  [(172, false), (183, false)],
  [(25, false), (37, false)],
  [(172, false), (184, false)],
  [(172, false), (192, false)],
  [(25, false), (46, false)],
  [(172, false), (193, false)],
  [(25, false), (47, false)],
  [(172, false), (194, false)],
  [(25, false), (48, false)],
  [(172, false), (195, false)],
  [(172, false), (196, false)],
  [(172, false), (205, false)],
  [(172, false), (206, false)],
  [(172, false), (207, false)],
  [(172, false), (208, false)],
  [(173, false), (181, false)],
  [(26, false), (35, false)],
  [(173, false), (182, false)],
  [(26, false), (36, false)],
  [(173, false), (183, false)],
  [(26, false), (37, false)],
  [(173, false), (184, false)],
  [(173, false), (193, false)],
  [(26, false), (47, false)],
  [(173, false), (194, false)],
  [(26, false), (48, false)],
  [(173, false), (195, false)],
  [(26, false), (49, false)],
  [(173, false), (196, false)],
  [(173, false), (206, false)],
  [(173, false), (207, false)],
  [(173, false), (208, false)],
  [(173, false), (209, false)],
  [(27, false), (28, false)],
  [(174, false), (175, false)],
  [(27, false), (29, false)],
  [(174, false), (176, false)],
  [(174, false), (177, false)],
  [(27, false), (38, false)],
  [(174, false), (185, false)],
  [(27, false), (39, false)],
  [(174, false), (186, false)],
  [(27, false), (40, false)],
  [(174, false), (187, false)],
  [(174, false), (188, false)],
  [(27, false), (50, false)]
]

private def shot23_R5ClauseChunk13 : Array (CNF.Clause Nat) := #[
  [(174, false), (197, false)],
  [(27, false), (51, false)],
  [(174, false), (198, false)],
  [(27, false), (52, false)],
  [(174, false), (199, false)],
  [(174, false), (200, false)],
  [(174, false), (210, false)],
  [(174, false), (211, false)],
  [(174, false), (212, false)],
  [(174, false), (213, false)],
  [(28, false), (29, false)],
  [(175, false), (176, false)],
  [(28, false), (30, false)],
  [(175, false), (177, false)],
  [(175, false), (178, false)],
  [(28, false), (38, false)],
  [(175, false), (185, false)],
  [(28, false), (39, false)],
  [(175, false), (186, false)],
  [(28, false), (40, false)],
  [(175, false), (187, false)],
  [(28, false), (41, false)],
  [(175, false), (188, false)],
  [(175, false), (189, false)],
  [(175, false), (197, false)],
  [(28, false), (51, false)],
  [(175, false), (198, false)],
  [(28, false), (52, false)],
  [(175, false), (199, false)],
  [(28, false), (53, false)],
  [(175, false), (200, false)],
  [(175, false), (201, false)],
  [(175, false), (211, false)],
  [(175, false), (212, false)],
  [(175, false), (213, false)],
  [(175, false), (214, false)],
  [(29, false), (30, false)],
  [(176, false), (177, false)],
  [(29, false), (31, false)],
  [(176, false), (178, false)],
  [(176, false), (179, false)],
  [(176, false), (185, false)],
  [(29, false), (39, false)],
  [(176, false), (186, false)],
  [(29, false), (40, false)],
  [(176, false), (187, false)],
  [(29, false), (41, false)],
  [(176, false), (188, false)],
  [(29, false), (42, false)],
  [(176, false), (189, false)],
  [(176, false), (190, false)],
  [(176, false), (198, false)],
  [(29, false), (52, false)],
  [(176, false), (199, false)],
  [(29, false), (53, false)],
  [(176, false), (200, false)],
  [(29, false), (54, false)],
  [(176, false), (201, false)],
  [(176, false), (202, false)],
  [(176, false), (212, false)],
  [(176, false), (213, false)],
  [(176, false), (214, false)],
  [(176, false), (215, false)],
  [(30, false), (31, false)]
]

private def shot23_R5ClauseChunk14 : Array (CNF.Clause Nat) := #[
  [(177, false), (178, false)],
  [(30, false), (32, false)],
  [(177, false), (179, false)],
  [(177, false), (180, false)],
  [(177, false), (186, false)],
  [(30, false), (40, false)],
  [(177, false), (187, false)],
  [(30, false), (41, false)],
  [(177, false), (188, false)],
  [(30, false), (42, false)],
  [(177, false), (189, false)],
  [(30, false), (43, false)],
  [(177, false), (190, false)],
  [(177, false), (191, false)],
  [(177, false), (199, false)],
  [(30, false), (53, false)],
  [(177, false), (200, false)],
  [(30, false), (54, false)],
  [(177, false), (201, false)],
  [(30, false), (55, false)],
  [(177, false), (202, false)],
  [(177, false), (203, false)],
  [(177, false), (213, false)],
  [(177, false), (214, false)],
  [(177, false), (215, false)],
  [(177, false), (216, false)],
  [(31, false), (32, false)],
  [(178, false), (179, false)],
  [(31, false), (33, false)],
  [(178, false), (180, false)],
  [(178, false), (181, false)],
  [(178, false), (187, false)],
  [(31, false), (41, false)],
  [(178, false), (188, false)],
  [(31, false), (42, false)],
  [(178, false), (189, false)],
  [(31, false), (43, false)],
  [(178, false), (190, false)],
  [(31, false), (44, false)],
  [(178, false), (191, false)],
  [(178, false), (192, false)],
  [(178, false), (200, false)],
  [(31, false), (54, false)],
  [(178, false), (201, false)],
  [(31, false), (55, false)],
  [(178, false), (202, false)],
  [(31, false), (56, false)],
  [(178, false), (203, false)],
  [(178, false), (204, false)],
  [(178, false), (214, false)],
  [(178, false), (215, false)],
  [(178, false), (216, false)],
  [(178, false), (217, false)],
  [(32, false), (33, false)],
  [(179, false), (180, false)],
  [(32, false), (34, false)],
  [(179, false), (181, false)],
  [(179, false), (182, false)],
  [(179, false), (188, false)],
  [(32, false), (42, false)],
  [(179, false), (189, false)],
  [(32, false), (43, false)],
  [(179, false), (190, false)],
  [(32, false), (44, false)]
]

private def shot23_R5ClauseChunk15 : Array (CNF.Clause Nat) := #[
  [(179, false), (191, false)],
  [(32, false), (45, false)],
  [(179, false), (192, false)],
  [(179, false), (193, false)],
  [(179, false), (201, false)],
  [(32, false), (55, false)],
  [(179, false), (202, false)],
  [(32, false), (56, false)],
  [(179, false), (203, false)],
  [(32, false), (57, false)],
  [(179, false), (204, false)],
  [(179, false), (205, false)],
  [(179, false), (215, false)],
  [(179, false), (216, false)],
  [(179, false), (217, false)],
  [(179, false), (218, false)],
  [(33, false), (34, false)],
  [(180, false), (181, false)],
  [(33, false), (35, false)],
  [(180, false), (182, false)],
  [(180, false), (183, false)],
  [(180, false), (189, false)],
  [(33, false), (43, false)],
  [(180, false), (190, false)],
  [(33, false), (44, false)],
  [(180, false), (191, false)],
  [(33, false), (45, false)],
  [(180, false), (192, false)],
  [(33, false), (46, false)],
  [(180, false), (193, false)],
  [(180, false), (194, false)],
  [(180, false), (202, false)],
  [(33, false), (56, false)],
  [(180, false), (203, false)],
  [(33, false), (57, false)],
  [(180, false), (204, false)],
  [(33, false), (58, false)],
  [(180, false), (205, false)],
  [(180, false), (206, false)],
  [(180, false), (216, false)],
  [(180, false), (217, false)],
  [(180, false), (218, false)],
  [(180, false), (219, false)],
  [(34, false), (35, false)],
  [(181, false), (182, false)],
  [(34, false), (36, false)],
  [(181, false), (183, false)],
  [(181, false), (184, false)],
  [(181, false), (190, false)],
  [(34, false), (44, false)],
  [(181, false), (191, false)],
  [(34, false), (45, false)],
  [(181, false), (192, false)],
  [(34, false), (46, false)],
  [(181, false), (193, false)],
  [(34, false), (47, false)],
  [(181, false), (194, false)],
  [(181, false), (195, false)],
  [(181, false), (203, false)],
  [(34, false), (57, false)],
  [(181, false), (204, false)],
  [(34, false), (58, false)],
  [(181, false), (205, false)],
  [(34, false), (59, false)]
]

private def shot23_R5ClauseChunk16 : Array (CNF.Clause Nat) := #[
  [(181, false), (206, false)],
  [(181, false), (207, false)],
  [(181, false), (217, false)],
  [(181, false), (218, false)],
  [(181, false), (219, false)],
  [(181, false), (220, false)],
  [(35, false), (36, false)],
  [(182, false), (183, false)],
  [(35, false), (37, false)],
  [(182, false), (184, false)],
  [(182, false), (191, false)],
  [(35, false), (45, false)],
  [(182, false), (192, false)],
  [(35, false), (46, false)],
  [(182, false), (193, false)],
  [(35, false), (47, false)],
  [(182, false), (194, false)],
  [(35, false), (48, false)],
  [(182, false), (195, false)],
  [(182, false), (196, false)],
  [(182, false), (204, false)],
  [(35, false), (58, false)],
  [(182, false), (205, false)],
  [(35, false), (59, false)],
  [(182, false), (206, false)],
  [(35, false), (60, false)],
  [(182, false), (207, false)],
  [(182, false), (208, false)],
  [(182, false), (218, false)],
  [(182, false), (219, false)],
  [(182, false), (220, false)],
  [(182, false), (221, false)],
  [(36, false), (37, false)],
  [(183, false), (184, false)],
  [(183, false), (192, false)],
  [(36, false), (46, false)],
  [(183, false), (193, false)],
  [(36, false), (47, false)],
  [(183, false), (194, false)],
  [(36, false), (48, false)],
  [(183, false), (195, false)],
  [(36, false), (49, false)],
  [(183, false), (196, false)],
  [(183, false), (205, false)],
  [(36, false), (59, false)],
  [(183, false), (206, false)],
  [(36, false), (60, false)],
  [(183, false), (207, false)],
  [(36, false), (61, false)],
  [(183, false), (208, false)],
  [(183, false), (209, false)],
  [(183, false), (219, false)],
  [(183, false), (220, false)],
  [(183, false), (221, false)],
  [(183, false), (222, false)],
  [(184, false), (193, false)],
  [(37, false), (47, false)],
  [(184, false), (194, false)],
  [(37, false), (48, false)],
  [(184, false), (195, false)],
  [(37, false), (49, false)],
  [(184, false), (196, false)],
  [(184, false), (206, false)],
  [(37, false), (60, false)]
]

private def shot23_R5ClauseChunk17 : Array (CNF.Clause Nat) := #[
  [(184, false), (207, false)],
  [(37, false), (61, false)],
  [(184, false), (208, false)],
  [(37, false), (62, false)],
  [(184, false), (209, false)],
  [(184, false), (220, false)],
  [(184, false), (221, false)],
  [(184, false), (222, false)],
  [(184, false), (223, false)],
  [(38, false), (39, false)],
  [(185, false), (186, false)],
  [(38, false), (40, false)],
  [(185, false), (187, false)],
  [(185, false), (188, false)],
  [(38, false), (50, false)],
  [(185, false), (197, false)],
  [(38, false), (51, false)],
  [(185, false), (198, false)],
  [(38, false), (52, false)],
  [(185, false), (199, false)],
  [(185, false), (200, false)],
  [(38, false), (63, false)],
  [(185, false), (210, false)],
  [(38, false), (64, false)],
  [(185, false), (211, false)],
  [(38, false), (65, false)],
  [(185, false), (212, false)],
  [(185, false), (213, false)],
  [(185, false), (224, false)],
  [(185, false), (225, false)],
  [(185, false), (226, false)],
  [(39, false), (40, false)],
  [(186, false), (187, false)],
  [(39, false), (41, false)],
  [(186, false), (188, false)],
  [(186, false), (189, false)],
  [(39, false), (50, false)],
  [(186, false), (197, false)],
  [(39, false), (51, false)],
  [(186, false), (198, false)],
  [(39, false), (52, false)],
  [(186, false), (199, false)],
  [(39, false), (53, false)],
  [(186, false), (200, false)],
  [(186, false), (201, false)],
  [(186, false), (210, false)],
  [(39, false), (64, false)],
  [(186, false), (211, false)],
  [(39, false), (65, false)],
  [(186, false), (212, false)],
  [(39, false), (66, false)],
  [(186, false), (213, false)],
  [(186, false), (214, false)],
  [(186, false), (224, false)],
  [(186, false), (225, false)],
  [(186, false), (226, false)],
  [(186, false), (227, false)],
  [(40, false), (41, false)],
  [(187, false), (188, false)],
  [(40, false), (42, false)],
  [(187, false), (189, false)],
  [(187, false), (190, false)],
  [(187, false), (197, false)],
  [(40, false), (51, false)]
]

private def shot23_R5ClauseChunk18 : Array (CNF.Clause Nat) := #[
  [(187, false), (198, false)],
  [(40, false), (52, false)],
  [(187, false), (199, false)],
  [(40, false), (53, false)],
  [(187, false), (200, false)],
  [(40, false), (54, false)],
  [(187, false), (201, false)],
  [(187, false), (202, false)],
  [(187, false), (211, false)],
  [(40, false), (65, false)],
  [(187, false), (212, false)],
  [(40, false), (66, false)],
  [(187, false), (213, false)],
  [(40, false), (67, false)],
  [(187, false), (214, false)],
  [(187, false), (215, false)],
  [(187, false), (225, false)],
  [(187, false), (226, false)],
  [(187, false), (227, false)],
  [(187, false), (228, false)],
  [(41, false), (42, false)],
  [(188, false), (189, false)],
  [(41, false), (43, false)],
  [(188, false), (190, false)],
  [(188, false), (191, false)],
  [(188, false), (198, false)],
  [(41, false), (52, false)],
  [(188, false), (199, false)],
  [(41, false), (53, false)],
  [(188, false), (200, false)],
  [(41, false), (54, false)],
  [(188, false), (201, false)],
  [(41, false), (55, false)],
  [(188, false), (202, false)],
  [(188, false), (203, false)],
  [(188, false), (212, false)],
  [(41, false), (66, false)],
  [(188, false), (213, false)],
  [(41, false), (67, false)],
  [(188, false), (214, false)],
  [(41, false), (68, false)],
  [(188, false), (215, false)],
  [(188, false), (216, false)],
  [(188, false), (226, false)],
  [(188, false), (227, false)],
  [(188, false), (228, false)],
  [(188, false), (229, false)],
  [(42, false), (43, false)],
  [(189, false), (190, false)],
  [(42, false), (44, false)],
  [(189, false), (191, false)],
  [(189, false), (192, false)],
  [(189, false), (199, false)],
  [(42, false), (53, false)],
  [(189, false), (200, false)],
  [(42, false), (54, false)],
  [(189, false), (201, false)],
  [(42, false), (55, false)],
  [(189, false), (202, false)],
  [(42, false), (56, false)],
  [(189, false), (203, false)],
  [(189, false), (204, false)],
  [(189, false), (213, false)],
  [(42, false), (67, false)]
]

private def shot23_R5ClauseChunk19 : Array (CNF.Clause Nat) := #[
  [(189, false), (214, false)],
  [(42, false), (68, false)],
  [(189, false), (215, false)],
  [(42, false), (69, false)],
  [(189, false), (216, false)],
  [(189, false), (217, false)],
  [(189, false), (227, false)],
  [(189, false), (228, false)],
  [(189, false), (229, false)],
  [(189, false), (230, false)],
  [(43, false), (44, false)],
  [(190, false), (191, false)],
  [(43, false), (45, false)],
  [(190, false), (192, false)],
  [(190, false), (193, false)],
  [(190, false), (200, false)],
  [(43, false), (54, false)],
  [(190, false), (201, false)],
  [(43, false), (55, false)],
  [(190, false), (202, false)],
  [(43, false), (56, false)],
  [(190, false), (203, false)],
  [(43, false), (57, false)],
  [(190, false), (204, false)],
  [(190, false), (205, false)],
  [(190, false), (214, false)],
  [(43, false), (68, false)],
  [(190, false), (215, false)],
  [(43, false), (69, false)],
  [(190, false), (216, false)],
  [(43, false), (70, false)],
  [(190, false), (217, false)],
  [(190, false), (218, false)],
  [(190, false), (228, false)],
  [(190, false), (229, false)],
  [(190, false), (230, false)],
  [(190, false), (231, false)],
  [(44, false), (45, false)],
  [(191, false), (192, false)],
  [(44, false), (46, false)],
  [(191, false), (193, false)],
  [(191, false), (194, false)],
  [(191, false), (201, false)],
  [(44, false), (55, false)],
  [(191, false), (202, false)],
  [(44, false), (56, false)],
  [(191, false), (203, false)],
  [(44, false), (57, false)],
  [(191, false), (204, false)],
  [(44, false), (58, false)],
  [(191, false), (205, false)],
  [(191, false), (206, false)],
  [(191, false), (215, false)],
  [(44, false), (69, false)],
  [(191, false), (216, false)],
  [(44, false), (70, false)],
  [(191, false), (217, false)],
  [(44, false), (71, false)],
  [(191, false), (218, false)],
  [(191, false), (219, false)],
  [(191, false), (229, false)],
  [(191, false), (230, false)],
  [(191, false), (231, false)],
  [(191, false), (232, false)]
]

private def shot23_R5ClauseChunk20 : Array (CNF.Clause Nat) := #[
  [(45, false), (46, false)],
  [(192, false), (193, false)],
  [(45, false), (47, false)],
  [(192, false), (194, false)],
  [(192, false), (195, false)],
  [(192, false), (202, false)],
  [(45, false), (56, false)],
  [(192, false), (203, false)],
  [(45, false), (57, false)],
  [(192, false), (204, false)],
  [(45, false), (58, false)],
  [(192, false), (205, false)],
  [(45, false), (59, false)],
  [(192, false), (206, false)],
  [(192, false), (207, false)],
  [(192, false), (216, false)],
  [(45, false), (70, false)],
  [(192, false), (217, false)],
  [(45, false), (71, false)],
  [(192, false), (218, false)],
  [(45, false), (72, false)],
  [(192, false), (219, false)],
  [(192, false), (220, false)],
  [(192, false), (230, false)],
  [(192, false), (231, false)],
  [(192, false), (232, false)],
  [(192, false), (233, false)],
  [(46, false), (47, false)],
  [(193, false), (194, false)],
  [(46, false), (48, false)],
  [(193, false), (195, false)],
  [(193, false), (196, false)],
  [(193, false), (203, false)],
  [(46, false), (57, false)],
  [(193, false), (204, false)],
  [(46, false), (58, false)],
  [(193, false), (205, false)],
  [(46, false), (59, false)],
  [(193, false), (206, false)],
  [(46, false), (60, false)],
  [(193, false), (207, false)],
  [(193, false), (208, false)],
  [(193, false), (217, false)],
  [(46, false), (71, false)],
  [(193, false), (218, false)],
  [(46, false), (72, false)],
  [(193, false), (219, false)],
  [(46, false), (73, false)],
  [(193, false), (220, false)],
  [(193, false), (221, false)],
  [(193, false), (231, false)],
  [(193, false), (232, false)],
  [(193, false), (233, false)],
  [(193, false), (234, false)],
  [(47, false), (48, false)],
  [(194, false), (195, false)],
  [(47, false), (49, false)],
  [(194, false), (196, false)],
  [(194, false), (204, false)],
  [(47, false), (58, false)],
  [(194, false), (205, false)],
  [(47, false), (59, false)],
  [(194, false), (206, false)],
  [(47, false), (60, false)]
]

private def shot23_R5ClauseChunk21 : Array (CNF.Clause Nat) := #[
  [(194, false), (207, false)],
  [(47, false), (61, false)],
  [(194, false), (208, false)],
  [(194, false), (209, false)],
  [(194, false), (218, false)],
  [(47, false), (72, false)],
  [(194, false), (219, false)],
  [(47, false), (73, false)],
  [(194, false), (220, false)],
  [(47, false), (74, false)],
  [(194, false), (221, false)],
  [(194, false), (222, false)],
  [(194, false), (232, false)],
  [(194, false), (233, false)],
  [(194, false), (234, false)],
  [(194, false), (235, false)],
  [(48, false), (49, false)],
  [(195, false), (196, false)],
  [(195, false), (205, false)],
  [(48, false), (59, false)],
  [(195, false), (206, false)],
  [(48, false), (60, false)],
  [(195, false), (207, false)],
  [(48, false), (61, false)],
  [(195, false), (208, false)],
  [(48, false), (62, false)],
  [(195, false), (209, false)],
  [(195, false), (219, false)],
  [(48, false), (73, false)],
  [(195, false), (220, false)],
  [(48, false), (74, false)],
  [(195, false), (221, false)],
  [(48, false), (75, false)],
  [(195, false), (222, false)],
  [(195, false), (223, false)],
  [(195, false), (233, false)],
  [(195, false), (234, false)],
  [(195, false), (235, false)],
  [(195, false), (236, false)],
  [(196, false), (206, false)],
  [(49, false), (60, false)],
  [(196, false), (207, false)],
  [(49, false), (61, false)],
  [(196, false), (208, false)],
  [(49, false), (62, false)],
  [(196, false), (209, false)],
  [(196, false), (220, false)],
  [(49, false), (74, false)],
  [(196, false), (221, false)],
  [(49, false), (75, false)],
  [(196, false), (222, false)],
  [(49, false), (76, false)],
  [(196, false), (223, false)],
  [(196, false), (234, false)],
  [(196, false), (235, false)],
  [(196, false), (236, false)],
  [(50, false), (51, false)],
  [(197, false), (198, false)],
  [(50, false), (52, false)],
  [(197, false), (199, false)],
  [(197, false), (200, false)],
  [(50, false), (63, false)],
  [(197, false), (210, false)],
  [(50, false), (64, false)]
]

private def shot23_R5ClauseChunk22 : Array (CNF.Clause Nat) := #[
  [(197, false), (211, false)],
  [(50, false), (65, false)],
  [(197, false), (212, false)],
  [(197, false), (213, false)],
  [(50, false), (77, false)],
  [(197, false), (224, false)],
  [(50, false), (78, false)],
  [(197, false), (225, false)],
  [(197, false), (226, false)],
  [(197, false), (237, false)],
  [(197, false), (238, false)],
  [(51, false), (52, false)],
  [(198, false), (199, false)],
  [(51, false), (53, false)],
  [(198, false), (200, false)],
  [(198, false), (201, false)],
  [(51, false), (63, false)],
  [(198, false), (210, false)],
  [(51, false), (64, false)],
  [(198, false), (211, false)],
  [(51, false), (65, false)],
  [(198, false), (212, false)],
  [(51, false), (66, false)],
  [(198, false), (213, false)],
  [(198, false), (214, false)],
  [(51, false), (77, false)],
  [(198, false), (224, false)],
  [(51, false), (78, false)],
  [(198, false), (225, false)],
  [(51, false), (79, false)],
  [(198, false), (226, false)],
  [(198, false), (227, false)],
  [(198, false), (237, false)],
  [(198, false), (238, false)],
  [(198, false), (239, false)],
  [(52, false), (53, false)],
  [(199, false), (200, false)],
  [(52, false), (54, false)],
  [(199, false), (201, false)],
  [(199, false), (202, false)],
  [(199, false), (210, false)],
  [(52, false), (64, false)],
  [(199, false), (211, false)],
  [(52, false), (65, false)],
  [(199, false), (212, false)],
  [(52, false), (66, false)],
  [(199, false), (213, false)],
  [(52, false), (67, false)],
  [(199, false), (214, false)],
  [(199, false), (215, false)],
  [(199, false), (224, false)],
  [(52, false), (78, false)],
  [(199, false), (225, false)],
  [(52, false), (79, false)],
  [(199, false), (226, false)],
  [(52, false), (80, false)],
  [(199, false), (227, false)],
  [(199, false), (228, false)],
  [(199, false), (237, false)],
  [(199, false), (238, false)],
  [(199, false), (239, false)],
  [(199, false), (240, false)],
  [(53, false), (54, false)],
  [(200, false), (201, false)]
]

private def shot23_R5ClauseChunk23 : Array (CNF.Clause Nat) := #[
  [(53, false), (55, false)],
  [(200, false), (202, false)],
  [(200, false), (203, false)],
  [(200, false), (211, false)],
  [(53, false), (65, false)],
  [(200, false), (212, false)],
  [(53, false), (66, false)],
  [(200, false), (213, false)],
  [(53, false), (67, false)],
  [(200, false), (214, false)],
  [(53, false), (68, false)],
  [(200, false), (215, false)],
  [(200, false), (216, false)],
  [(200, false), (225, false)],
  [(53, false), (79, false)],
  [(200, false), (226, false)],
  [(53, false), (80, false)],
  [(200, false), (227, false)],
  [(53, false), (81, false)],
  [(200, false), (228, false)],
  [(200, false), (229, false)],
  [(200, false), (238, false)],
  [(200, false), (239, false)],
  [(200, false), (240, false)],
  [(200, false), (241, false)],
  [(54, false), (55, false)],
  [(201, false), (202, false)],
  [(54, false), (56, false)],
  [(201, false), (203, false)],
  [(201, false), (204, false)],
  [(201, false), (212, false)],
  [(54, false), (66, false)],
  [(201, false), (213, false)],
  [(54, false), (67, false)],
  [(201, false), (214, false)],
  [(54, false), (68, false)],
  [(201, false), (215, false)],
  [(54, false), (69, false)],
  [(201, false), (216, false)],
  [(201, false), (217, false)],
  [(201, false), (226, false)],
  [(54, false), (80, false)],
  [(201, false), (227, false)],
  [(54, false), (81, false)],
  [(201, false), (228, false)],
  [(54, false), (82, false)],
  [(201, false), (229, false)],
  [(201, false), (230, false)],
  [(201, false), (239, false)],
  [(201, false), (240, false)],
  [(201, false), (241, false)],
  [(201, false), (242, false)],
  [(55, false), (56, false)],
  [(202, false), (203, false)],
  [(55, false), (57, false)],
  [(202, false), (204, false)],
  [(202, false), (205, false)],
  [(202, false), (213, false)],
  [(55, false), (67, false)],
  [(202, false), (214, false)],
  [(55, false), (68, false)],
  [(202, false), (215, false)],
  [(55, false), (69, false)],
  [(202, false), (216, false)]
]

private def shot23_R5ClauseChunk24 : Array (CNF.Clause Nat) := #[
  [(55, false), (70, false)],
  [(202, false), (217, false)],
  [(202, false), (218, false)],
  [(202, false), (227, false)],
  [(55, false), (81, false)],
  [(202, false), (228, false)],
  [(55, false), (82, false)],
  [(202, false), (229, false)],
  [(55, false), (83, false)],
  [(202, false), (230, false)],
  [(202, false), (231, false)],
  [(202, false), (240, false)],
  [(202, false), (241, false)],
  [(202, false), (242, false)],
  [(202, false), (243, false)],
  [(56, false), (57, false)],
  [(203, false), (204, false)],
  [(56, false), (58, false)],
  [(203, false), (205, false)],
  [(203, false), (206, false)],
  [(203, false), (214, false)],
  [(56, false), (68, false)],
  [(203, false), (215, false)],
  [(56, false), (69, false)],
  [(203, false), (216, false)],
  [(56, false), (70, false)],
  [(203, false), (217, false)],
  [(56, false), (71, false)],
  [(203, false), (218, false)],
  [(203, false), (219, false)],
  [(203, false), (228, false)],
  [(56, false), (82, false)],
  [(203, false), (229, false)],
  [(56, false), (83, false)],
  [(203, false), (230, false)],
  [(56, false), (84, false)],
  [(203, false), (231, false)],
  [(203, false), (232, false)],
  [(203, false), (241, false)],
  [(203, false), (242, false)],
  [(203, false), (243, false)],
  [(203, false), (244, false)],
  [(57, false), (58, false)],
  [(204, false), (205, false)],
  [(57, false), (59, false)],
  [(204, false), (206, false)],
  [(204, false), (207, false)],
  [(204, false), (215, false)],
  [(57, false), (69, false)],
  [(204, false), (216, false)],
  [(57, false), (70, false)],
  [(204, false), (217, false)],
  [(57, false), (71, false)],
  [(204, false), (218, false)],
  [(57, false), (72, false)],
  [(204, false), (219, false)],
  [(204, false), (220, false)],
  [(204, false), (229, false)],
  [(57, false), (83, false)],
  [(204, false), (230, false)],
  [(57, false), (84, false)],
  [(204, false), (231, false)],
  [(57, false), (85, false)],
  [(204, false), (232, false)]
]

private def shot23_R5ClauseChunk25 : Array (CNF.Clause Nat) := #[
  [(204, false), (233, false)],
  [(204, false), (242, false)],
  [(204, false), (243, false)],
  [(204, false), (244, false)],
  [(204, false), (245, false)],
  [(58, false), (59, false)],
  [(205, false), (206, false)],
  [(58, false), (60, false)],
  [(205, false), (207, false)],
  [(205, false), (208, false)],
  [(205, false), (216, false)],
  [(58, false), (70, false)],
  [(205, false), (217, false)],
  [(58, false), (71, false)],
  [(205, false), (218, false)],
  [(58, false), (72, false)],
  [(205, false), (219, false)],
  [(58, false), (73, false)],
  [(205, false), (220, false)],
  [(205, false), (221, false)],
  [(205, false), (230, false)],
  [(58, false), (84, false)],
  [(205, false), (231, false)],
  [(58, false), (85, false)],
  [(205, false), (232, false)],
  [(58, false), (86, false)],
  [(205, false), (233, false)],
  [(205, false), (234, false)],
  [(205, false), (243, false)],
  [(205, false), (244, false)],
  [(205, false), (245, false)],
  [(205, false), (246, false)],
  [(59, false), (60, false)],
  [(206, false), (207, false)],
  [(59, false), (61, false)],
  [(206, false), (208, false)],
  [(206, false), (209, false)],
  [(206, false), (217, false)],
  [(59, false), (71, false)],
  [(206, false), (218, false)],
  [(59, false), (72, false)],
  [(206, false), (219, false)],
  [(59, false), (73, false)],
  [(206, false), (220, false)],
  [(59, false), (74, false)],
  [(206, false), (221, false)],
  [(206, false), (222, false)],
  [(206, false), (231, false)],
  [(59, false), (85, false)],
  [(206, false), (232, false)],
  [(59, false), (86, false)],
  [(206, false), (233, false)],
  [(59, false), (87, false)],
  [(206, false), (234, false)],
  [(206, false), (235, false)],
  [(206, false), (244, false)],
  [(206, false), (245, false)],
  [(206, false), (246, false)],
  [(206, false), (247, false)],
  [(60, false), (61, false)],
  [(207, false), (208, false)],
  [(60, false), (62, false)],
  [(207, false), (209, false)],
  [(207, false), (218, false)]
]

private def shot23_R5ClauseChunk26 : Array (CNF.Clause Nat) := #[
  [(60, false), (72, false)],
  [(207, false), (219, false)],
  [(60, false), (73, false)],
  [(207, false), (220, false)],
  [(60, false), (74, false)],
  [(207, false), (221, false)],
  [(60, false), (75, false)],
  [(207, false), (222, false)],
  [(207, false), (223, false)],
  [(207, false), (232, false)],
  [(60, false), (86, false)],
  [(207, false), (233, false)],
  [(60, false), (87, false)],
  [(207, false), (234, false)],
  [(60, false), (88, false)],
  [(207, false), (235, false)],
  [(207, false), (236, false)],
  [(207, false), (245, false)],
  [(207, false), (246, false)],
  [(207, false), (247, false)],
  [(207, false), (248, false)],
  [(61, false), (62, false)],
  [(208, false), (209, false)],
  [(208, false), (219, false)],
  [(61, false), (73, false)],
  [(208, false), (220, false)],
  [(61, false), (74, false)],
  [(208, false), (221, false)],
  [(61, false), (75, false)],
  [(208, false), (222, false)],
  [(61, false), (76, false)],
  [(208, false), (223, false)],
  [(208, false), (233, false)],
  [(61, false), (87, false)],
  [(208, false), (234, false)],
  [(61, false), (88, false)],
  [(208, false), (235, false)],
  [(61, false), (89, false)],
  [(208, false), (236, false)],
  [(208, false), (246, false)],
  [(208, false), (247, false)],
  [(208, false), (248, false)],
  [(209, false), (220, false)],
  [(62, false), (74, false)],
  [(209, false), (221, false)],
  [(62, false), (75, false)],
  [(209, false), (222, false)],
  [(62, false), (76, false)],
  [(209, false), (223, false)],
  [(209, false), (234, false)],
  [(62, false), (88, false)],
  [(209, false), (235, false)],
  [(62, false), (89, false)],
  [(209, false), (236, false)],
  [(209, false), (247, false)],
  [(209, false), (248, false)],
  [(63, false), (64, false)],
  [(210, false), (211, false)],
  [(63, false), (65, false)],
  [(210, false), (212, false)],
  [(210, false), (213, false)],
  [(63, false), (77, false)],
  [(210, false), (224, false)],
  [(63, false), (78, false)]
]

private def shot23_R5ClauseChunk27 : Array (CNF.Clause Nat) := #[
  [(210, false), (225, false)],
  [(210, false), (226, false)],
  [(63, false), (90, false)],
  [(210, false), (237, false)],
  [(210, false), (238, false)],
  [(210, false), (249, false)],
  [(64, false), (65, false)],
  [(211, false), (212, false)],
  [(64, false), (66, false)],
  [(211, false), (213, false)],
  [(211, false), (214, false)],
  [(64, false), (77, false)],
  [(211, false), (224, false)],
  [(64, false), (78, false)],
  [(211, false), (225, false)],
  [(64, false), (79, false)],
  [(211, false), (226, false)],
  [(211, false), (227, false)],
  [(64, false), (90, false)],
  [(211, false), (237, false)],
  [(64, false), (91, false)],
  [(211, false), (238, false)],
  [(211, false), (239, false)],
  [(211, false), (249, false)],
  [(211, false), (250, false)],
  [(65, false), (66, false)],
  [(212, false), (213, false)],
  [(65, false), (67, false)],
  [(212, false), (214, false)],
  [(212, false), (215, false)],
  [(65, false), (77, false)],
  [(212, false), (224, false)],
  [(65, false), (78, false)],
  [(212, false), (225, false)],
  [(65, false), (79, false)],
  [(212, false), (226, false)],
  [(65, false), (80, false)],
  [(212, false), (227, false)],
  [(212, false), (228, false)],
  [(65, false), (90, false)],
  [(212, false), (237, false)],
  [(65, false), (91, false)],
  [(212, false), (238, false)],
  [(65, false), (92, false)],
  [(212, false), (239, false)],
  [(212, false), (240, false)],
  [(212, false), (249, false)],
  [(212, false), (250, false)],
  [(212, false), (251, false)],
  [(66, false), (67, false)],
  [(213, false), (214, false)],
  [(66, false), (68, false)],
  [(213, false), (215, false)],
  [(213, false), (216, false)],
  [(213, false), (224, false)],
  [(66, false), (78, false)],
  [(213, false), (225, false)],
  [(66, false), (79, false)],
  [(213, false), (226, false)],
  [(66, false), (80, false)],
  [(213, false), (227, false)],
  [(66, false), (81, false)],
  [(213, false), (228, false)],
  [(213, false), (229, false)]
]

private def shot23_R5ClauseChunk28 : Array (CNF.Clause Nat) := #[
  [(213, false), (237, false)],
  [(66, false), (91, false)],
  [(213, false), (238, false)],
  [(66, false), (92, false)],
  [(213, false), (239, false)],
  [(66, false), (93, false)],
  [(213, false), (240, false)],
  [(213, false), (241, false)],
  [(213, false), (249, false)],
  [(213, false), (250, false)],
  [(213, false), (251, false)],
  [(213, false), (252, false)],
  [(67, false), (68, false)],
  [(214, false), (215, false)],
  [(67, false), (69, false)],
  [(214, false), (216, false)],
  [(214, false), (217, false)],
  [(214, false), (225, false)],
  [(67, false), (79, false)],
  [(214, false), (226, false)],
  [(67, false), (80, false)],
  [(214, false), (227, false)],
  [(67, false), (81, false)],
  [(214, false), (228, false)],
  [(67, false), (82, false)],
  [(214, false), (229, false)],
  [(214, false), (230, false)],
  [(214, false), (238, false)],
  [(67, false), (92, false)],
  [(214, false), (239, false)],
  [(67, false), (93, false)],
  [(214, false), (240, false)],
  [(67, false), (94, false)],
  [(214, false), (241, false)],
  [(214, false), (242, false)],
  [(214, false), (250, false)],
  [(214, false), (251, false)],
  [(214, false), (252, false)],
  [(214, false), (253, false)],
  [(68, false), (69, false)],
  [(215, false), (216, false)],
  [(68, false), (70, false)],
  [(215, false), (217, false)],
  [(215, false), (218, false)],
  [(215, false), (226, false)],
  [(68, false), (80, false)],
  [(215, false), (227, false)],
  [(68, false), (81, false)],
  [(215, false), (228, false)],
  [(68, false), (82, false)],
  [(215, false), (229, false)],
  [(68, false), (83, false)],
  [(215, false), (230, false)],
  [(215, false), (231, false)],
  [(215, false), (239, false)],
  [(68, false), (93, false)],
  [(215, false), (240, false)],
  [(68, false), (94, false)],
  [(215, false), (241, false)],
  [(68, false), (95, false)],
  [(215, false), (242, false)],
  [(215, false), (243, false)],
  [(215, false), (251, false)],
  [(215, false), (252, false)]
]

private def shot23_R5ClauseChunk29 : Array (CNF.Clause Nat) := #[
  [(215, false), (253, false)],
  [(215, false), (254, false)],
  [(69, false), (70, false)],
  [(216, false), (217, false)],
  [(69, false), (71, false)],
  [(216, false), (218, false)],
  [(216, false), (219, false)],
  [(216, false), (227, false)],
  [(69, false), (81, false)],
  [(216, false), (228, false)],
  [(69, false), (82, false)],
  [(216, false), (229, false)],
  [(69, false), (83, false)],
  [(216, false), (230, false)],
  [(69, false), (84, false)],
  [(216, false), (231, false)],
  [(216, false), (232, false)],
  [(216, false), (240, false)],
  [(69, false), (94, false)],
  [(216, false), (241, false)],
  [(69, false), (95, false)],
  [(216, false), (242, false)],
  [(69, false), (96, false)],
  [(216, false), (243, false)],
  [(216, false), (244, false)],
  [(216, false), (252, false)],
  [(216, false), (253, false)],
  [(216, false), (254, false)],
  [(216, false), (255, false)],
  [(70, false), (71, false)],
  [(217, false), (218, false)],
  [(70, false), (72, false)],
  [(217, false), (219, false)],
  [(217, false), (220, false)],
  [(217, false), (228, false)],
  [(70, false), (82, false)],
  [(217, false), (229, false)],
  [(70, false), (83, false)],
  [(217, false), (230, false)],
  [(70, false), (84, false)],
  [(217, false), (231, false)],
  [(70, false), (85, false)],
  [(217, false), (232, false)],
  [(217, false), (233, false)],
  [(217, false), (241, false)],
  [(70, false), (95, false)],
  [(217, false), (242, false)],
  [(70, false), (96, false)],
  [(217, false), (243, false)],
  [(70, false), (97, false)],
  [(217, false), (244, false)],
  [(217, false), (245, false)],
  [(217, false), (253, false)],
  [(217, false), (254, false)],
  [(217, false), (255, false)],
  [(217, false), (256, false)],
  [(71, false), (72, false)],
  [(218, false), (219, false)],
  [(71, false), (73, false)],
  [(218, false), (220, false)],
  [(218, false), (221, false)],
  [(218, false), (229, false)],
  [(71, false), (83, false)],
  [(218, false), (230, false)]
]

private def shot23_R5ClauseChunk30 : Array (CNF.Clause Nat) := #[
  [(71, false), (84, false)],
  [(218, false), (231, false)],
  [(71, false), (85, false)],
  [(218, false), (232, false)],
  [(71, false), (86, false)],
  [(218, false), (233, false)],
  [(218, false), (234, false)],
  [(218, false), (242, false)],
  [(71, false), (96, false)],
  [(218, false), (243, false)],
  [(71, false), (97, false)],
  [(218, false), (244, false)],
  [(71, false), (98, false)],
  [(218, false), (245, false)],
  [(218, false), (246, false)],
  [(218, false), (254, false)],
  [(218, false), (255, false)],
  [(218, false), (256, false)],
  [(218, false), (257, false)],
  [(72, false), (73, false)],
  [(219, false), (220, false)],
  [(72, false), (74, false)],
  [(219, false), (221, false)],
  [(219, false), (222, false)],
  [(219, false), (230, false)],
  [(72, false), (84, false)],
  [(219, false), (231, false)],
  [(72, false), (85, false)],
  [(219, false), (232, false)],
  [(72, false), (86, false)],
  [(219, false), (233, false)],
  [(72, false), (87, false)],
  [(219, false), (234, false)],
  [(219, false), (235, false)],
  [(219, false), (243, false)],
  [(72, false), (97, false)],
  [(219, false), (244, false)],
  [(72, false), (98, false)],
  [(219, false), (245, false)],
  [(72, false), (99, false)],
  [(219, false), (246, false)],
  [(219, false), (247, false)],
  [(219, false), (255, false)],
  [(219, false), (256, false)],
  [(219, false), (257, false)],
  [(219, false), (258, false)],
  [(73, false), (74, false)],
  [(220, false), (221, false)],
  [(73, false), (75, false)],
  [(220, false), (222, false)],
  [(220, false), (223, false)],
  [(220, false), (231, false)],
  [(73, false), (85, false)],
  [(220, false), (232, false)],
  [(73, false), (86, false)],
  [(220, false), (233, false)],
  [(73, false), (87, false)],
  [(220, false), (234, false)],
  [(73, false), (88, false)],
  [(220, false), (235, false)],
  [(220, false), (236, false)],
  [(220, false), (244, false)],
  [(73, false), (98, false)],
  [(220, false), (245, false)]
]

private def shot23_R5ClauseChunk31 : Array (CNF.Clause Nat) := #[
  [(73, false), (99, false)],
  [(220, false), (246, false)],
  [(73, false), (100, false)],
  [(220, false), (247, false)],
  [(220, false), (248, false)],
  [(220, false), (256, false)],
  [(220, false), (257, false)],
  [(220, false), (258, false)],
  [(220, false), (259, false)],
  [(74, false), (75, false)],
  [(221, false), (222, false)],
  [(74, false), (76, false)],
  [(221, false), (223, false)],
  [(221, false), (232, false)],
  [(74, false), (86, false)],
  [(221, false), (233, false)],
  [(74, false), (87, false)],
  [(221, false), (234, false)],
  [(74, false), (88, false)],
  [(221, false), (235, false)],
  [(74, false), (89, false)],
  [(221, false), (236, false)],
  [(221, false), (245, false)],
  [(74, false), (99, false)],
  [(221, false), (246, false)],
  [(74, false), (100, false)],
  [(221, false), (247, false)],
  [(74, false), (101, false)],
  [(221, false), (248, false)],
  [(221, false), (257, false)],
  [(221, false), (258, false)],
  [(221, false), (259, false)],
  [(75, false), (76, false)],
  [(222, false), (223, false)],
  [(222, false), (233, false)],
  [(75, false), (87, false)],
  [(222, false), (234, false)],
  [(75, false), (88, false)],
  [(222, false), (235, false)],
  [(75, false), (89, false)],
  [(222, false), (236, false)],
  [(222, false), (246, false)],
  [(75, false), (100, false)],
  [(222, false), (247, false)],
  [(75, false), (101, false)],
  [(222, false), (248, false)],
  [(222, false), (258, false)],
  [(222, false), (259, false)],
  [(223, false), (234, false)],
  [(76, false), (88, false)],
  [(223, false), (235, false)],
  [(76, false), (89, false)],
  [(223, false), (236, false)],
  [(223, false), (247, false)],
  [(76, false), (101, false)],
  [(223, false), (248, false)],
  [(223, false), (259, false)],
  [(77, false), (78, false)],
  [(224, false), (225, false)],
  [(77, false), (79, false)],
  [(224, false), (226, false)],
  [(224, false), (227, false)],
  [(77, false), (90, false)],
  [(224, false), (237, false)]
]

private def shot23_R5ClauseChunk32 : Array (CNF.Clause Nat) := #[
  [(77, false), (91, false)],
  [(224, false), (238, false)],
  [(224, false), (239, false)],
  [(77, false), (102, false)],
  [(224, false), (249, false)],
  [(224, false), (250, false)],
  [(224, false), (260, false)],
  [(78, false), (79, false)],
  [(225, false), (226, false)],
  [(78, false), (80, false)],
  [(225, false), (227, false)],
  [(225, false), (228, false)],
  [(78, false), (90, false)],
  [(225, false), (237, false)],
  [(78, false), (91, false)],
  [(225, false), (238, false)],
  [(78, false), (92, false)],
  [(225, false), (239, false)],
  [(225, false), (240, false)],
  [(78, false), (102, false)],
  [(225, false), (249, false)],
  [(78, false), (103, false)],
  [(225, false), (250, false)],
  [(225, false), (251, false)],
  [(225, false), (260, false)],
  [(225, false), (261, false)],
  [(79, false), (80, false)],
  [(226, false), (227, false)],
  [(79, false), (81, false)],
  [(226, false), (228, false)],
  [(226, false), (229, false)],
  [(79, false), (90, false)],
  [(226, false), (237, false)],
  [(79, false), (91, false)],
  [(226, false), (238, false)],
  [(79, false), (92, false)],
  [(226, false), (239, false)],
  [(79, false), (93, false)],
  [(226, false), (240, false)],
  [(226, false), (241, false)],
  [(79, false), (102, false)],
  [(226, false), (249, false)],
  [(79, false), (103, false)],
  [(226, false), (250, false)],
  [(79, false), (104, false)],
  [(226, false), (251, false)],
  [(226, false), (252, false)],
  [(226, false), (260, false)],
  [(226, false), (261, false)],
  [(226, false), (262, false)],
  [(80, false), (81, false)],
  [(227, false), (228, false)],
  [(80, false), (82, false)],
  [(227, false), (229, false)],
  [(227, false), (230, false)],
  [(227, false), (237, false)],
  [(80, false), (91, false)],
  [(227, false), (238, false)],
  [(80, false), (92, false)],
  [(227, false), (239, false)],
  [(80, false), (93, false)],
  [(227, false), (240, false)],
  [(80, false), (94, false)],
  [(227, false), (241, false)]
]

private def shot23_R5ClauseChunk33 : Array (CNF.Clause Nat) := #[
  [(227, false), (242, false)],
  [(227, false), (249, false)],
  [(80, false), (103, false)],
  [(227, false), (250, false)],
  [(80, false), (104, false)],
  [(227, false), (251, false)],
  [(80, false), (105, false)],
  [(227, false), (252, false)],
  [(227, false), (253, false)],
  [(227, false), (260, false)],
  [(227, false), (261, false)],
  [(227, false), (262, false)],
  [(227, false), (263, false)],
  [(81, false), (82, false)],
  [(228, false), (229, false)],
  [(81, false), (83, false)],
  [(228, false), (230, false)],
  [(228, false), (231, false)],
  [(228, false), (238, false)],
  [(81, false), (92, false)],
  [(228, false), (239, false)],
  [(81, false), (93, false)],
  [(228, false), (240, false)],
  [(81, false), (94, false)],
  [(228, false), (241, false)],
  [(81, false), (95, false)],
  [(228, false), (242, false)],
  [(228, false), (243, false)],
  [(228, false), (250, false)],
  [(81, false), (104, false)],
  [(228, false), (251, false)],
  [(81, false), (105, false)],
  [(228, false), (252, false)],
  [(81, false), (106, false)],
  [(228, false), (253, false)],
  [(228, false), (254, false)],
  [(228, false), (261, false)],
  [(228, false), (262, false)],
  [(228, false), (263, false)],
  [(228, false), (264, false)],
  [(82, false), (83, false)],
  [(229, false), (230, false)],
  [(82, false), (84, false)],
  [(229, false), (231, false)],
  [(229, false), (232, false)],
  [(229, false), (239, false)],
  [(82, false), (93, false)],
  [(229, false), (240, false)],
  [(82, false), (94, false)],
  [(229, false), (241, false)],
  [(82, false), (95, false)],
  [(229, false), (242, false)],
  [(82, false), (96, false)],
  [(229, false), (243, false)],
  [(229, false), (244, false)],
  [(229, false), (251, false)],
  [(82, false), (105, false)],
  [(229, false), (252, false)],
  [(82, false), (106, false)],
  [(229, false), (253, false)],
  [(82, false), (107, false)],
  [(229, false), (254, false)],
  [(229, false), (255, false)],
  [(229, false), (262, false)]
]

private def shot23_R5ClauseChunk34 : Array (CNF.Clause Nat) := #[
  [(229, false), (263, false)],
  [(229, false), (264, false)],
  [(229, false), (265, false)],
  [(83, false), (84, false)],
  [(230, false), (231, false)],
  [(83, false), (85, false)],
  [(230, false), (232, false)],
  [(230, false), (233, false)],
  [(230, false), (240, false)],
  [(83, false), (94, false)],
  [(230, false), (241, false)],
  [(83, false), (95, false)],
  [(230, false), (242, false)],
  [(83, false), (96, false)],
  [(230, false), (243, false)],
  [(83, false), (97, false)],
  [(230, false), (244, false)],
  [(230, false), (245, false)],
  [(230, false), (252, false)],
  [(83, false), (106, false)],
  [(230, false), (253, false)],
  [(83, false), (107, false)],
  [(230, false), (254, false)],
  [(83, false), (108, false)],
  [(230, false), (255, false)],
  [(230, false), (256, false)],
  [(230, false), (263, false)],
  [(230, false), (264, false)],
  [(230, false), (265, false)],
  [(230, false), (266, false)],
  [(84, false), (85, false)],
  [(231, false), (232, false)],
  [(84, false), (86, false)],
  [(231, false), (233, false)],
  [(231, false), (234, false)],
  [(231, false), (241, false)],
  [(84, false), (95, false)],
  [(231, false), (242, false)],
  [(84, false), (96, false)],
  [(231, false), (243, false)],
  [(84, false), (97, false)],
  [(231, false), (244, false)],
  [(84, false), (98, false)],
  [(231, false), (245, false)],
  [(231, false), (246, false)],
  [(231, false), (253, false)],
  [(84, false), (107, false)],
  [(231, false), (254, false)],
  [(84, false), (108, false)],
  [(231, false), (255, false)],
  [(84, false), (109, false)],
  [(231, false), (256, false)],
  [(231, false), (257, false)],
  [(231, false), (264, false)],
  [(231, false), (265, false)],
  [(231, false), (266, false)],
  [(231, false), (267, false)],
  [(85, false), (86, false)],
  [(232, false), (233, false)],
  [(85, false), (87, false)],
  [(232, false), (234, false)],
  [(232, false), (235, false)],
  [(232, false), (242, false)],
  [(85, false), (96, false)]
]

private def shot23_R5ClauseChunk35 : Array (CNF.Clause Nat) := #[
  [(232, false), (243, false)],
  [(85, false), (97, false)],
  [(232, false), (244, false)],
  [(85, false), (98, false)],
  [(232, false), (245, false)],
  [(85, false), (99, false)],
  [(232, false), (246, false)],
  [(232, false), (247, false)],
  [(232, false), (254, false)],
  [(85, false), (108, false)],
  [(232, false), (255, false)],
  [(85, false), (109, false)],
  [(232, false), (256, false)],
  [(85, false), (110, false)],
  [(232, false), (257, false)],
  [(232, false), (258, false)],
  [(232, false), (265, false)],
  [(232, false), (266, false)],
  [(232, false), (267, false)],
  [(232, false), (268, false)],
  [(86, false), (87, false)],
  [(233, false), (234, false)],
  [(86, false), (88, false)],
  [(233, false), (235, false)],
  [(233, false), (236, false)],
  [(233, false), (243, false)],
  [(86, false), (97, false)],
  [(233, false), (244, false)],
  [(86, false), (98, false)],
  [(233, false), (245, false)],
  [(86, false), (99, false)],
  [(233, false), (246, false)],
  [(86, false), (100, false)],
  [(233, false), (247, false)],
  [(233, false), (248, false)],
  [(233, false), (255, false)],
  [(86, false), (109, false)],
  [(233, false), (256, false)],
  [(86, false), (110, false)],
  [(233, false), (257, false)],
  [(86, false), (111, false)],
  [(233, false), (258, false)],
  [(233, false), (259, false)],
  [(233, false), (266, false)],
  [(233, false), (267, false)],
  [(233, false), (268, false)],
  [(233, false), (269, false)],
  [(87, false), (88, false)],
  [(234, false), (235, false)],
  [(87, false), (89, false)],
  [(234, false), (236, false)],
  [(234, false), (244, false)],
  [(87, false), (98, false)],
  [(234, false), (245, false)],
  [(87, false), (99, false)],
  [(234, false), (246, false)],
  [(87, false), (100, false)],
  [(234, false), (247, false)],
  [(87, false), (101, false)],
  [(234, false), (248, false)],
  [(234, false), (256, false)],
  [(87, false), (110, false)],
  [(234, false), (257, false)],
  [(87, false), (111, false)]
]

private def shot23_R5ClauseChunk36 : Array (CNF.Clause Nat) := #[
  [(234, false), (258, false)],
  [(87, false), (112, false)],
  [(234, false), (259, false)],
  [(234, false), (267, false)],
  [(234, false), (268, false)],
  [(234, false), (269, false)],
  [(88, false), (89, false)],
  [(235, false), (236, false)],
  [(235, false), (245, false)],
  [(88, false), (99, false)],
  [(235, false), (246, false)],
  [(88, false), (100, false)],
  [(235, false), (247, false)],
  [(88, false), (101, false)],
  [(235, false), (248, false)],
  [(235, false), (257, false)],
  [(88, false), (111, false)],
  [(235, false), (258, false)],
  [(88, false), (112, false)],
  [(235, false), (259, false)],
  [(235, false), (268, false)],
  [(235, false), (269, false)],
  [(236, false), (246, false)],
  [(89, false), (100, false)],
  [(236, false), (247, false)],
  [(89, false), (101, false)],
  [(236, false), (248, false)],
  [(236, false), (258, false)],
  [(89, false), (112, false)],
  [(236, false), (259, false)],
  [(236, false), (269, false)],
  [(90, false), (91, false)],
  [(237, false), (238, false)],
  [(90, false), (92, false)],
  [(237, false), (239, false)],
  [(237, false), (240, false)],
  [(90, false), (102, false)],
  [(237, false), (249, false)],
  [(90, false), (103, false)],
  [(237, false), (250, false)],
  [(237, false), (251, false)],
  [(90, false), (113, false)],
  [(237, false), (260, false)],
  [(237, false), (261, false)],
  [(237, false), (270, false)],
  [(91, false), (92, false)],
  [(238, false), (239, false)],
  [(91, false), (93, false)],
  [(238, false), (240, false)],
  [(238, false), (241, false)],
  [(91, false), (102, false)],
  [(238, false), (249, false)],
  [(91, false), (103, false)],
  [(238, false), (250, false)],
  [(91, false), (104, false)],
  [(238, false), (251, false)],
  [(238, false), (252, false)],
  [(91, false), (113, false)],
  [(238, false), (260, false)],
  [(91, false), (114, false)],
  [(238, false), (261, false)],
  [(238, false), (262, false)],
  [(238, false), (270, false)],
  [(238, false), (271, false)]
]

private def shot23_R5ClauseChunk37 : Array (CNF.Clause Nat) := #[
  [(92, false), (93, false)],
  [(239, false), (240, false)],
  [(92, false), (94, false)],
  [(239, false), (241, false)],
  [(239, false), (242, false)],
  [(92, false), (102, false)],
  [(239, false), (249, false)],
  [(92, false), (103, false)],
  [(239, false), (250, false)],
  [(92, false), (104, false)],
  [(239, false), (251, false)],
  [(92, false), (105, false)],
  [(239, false), (252, false)],
  [(239, false), (253, false)],
  [(92, false), (113, false)],
  [(239, false), (260, false)],
  [(92, false), (114, false)],
  [(239, false), (261, false)],
  [(92, false), (115, false)],
  [(239, false), (262, false)],
  [(239, false), (263, false)],
  [(239, false), (270, false)],
  [(239, false), (271, false)],
  [(239, false), (272, false)],
  [(93, false), (94, false)],
  [(240, false), (241, false)],
  [(93, false), (95, false)],
  [(240, false), (242, false)],
  [(240, false), (243, false)],
  [(240, false), (249, false)],
  [(93, false), (103, false)],
  [(240, false), (250, false)],
  [(93, false), (104, false)],
  [(240, false), (251, false)],
  [(93, false), (105, false)],
  [(240, false), (252, false)],
  [(93, false), (106, false)],
  [(240, false), (253, false)],
  [(240, false), (254, false)],
  [(240, false), (260, false)],
  [(93, false), (114, false)],
  [(240, false), (261, false)],
  [(93, false), (115, false)],
  [(240, false), (262, false)],
  [(93, false), (116, false)],
  [(240, false), (263, false)],
  [(240, false), (264, false)],
  [(240, false), (270, false)],
  [(240, false), (271, false)],
  [(240, false), (272, false)],
  [(240, false), (273, false)],
  [(94, false), (95, false)],
  [(241, false), (242, false)],
  [(94, false), (96, false)],
  [(241, false), (243, false)],
  [(241, false), (244, false)],
  [(241, false), (250, false)],
  [(94, false), (104, false)],
  [(241, false), (251, false)],
  [(94, false), (105, false)],
  [(241, false), (252, false)],
  [(94, false), (106, false)],
  [(241, false), (253, false)],
  [(94, false), (107, false)]
]

private def shot23_R5ClauseChunk38 : Array (CNF.Clause Nat) := #[
  [(241, false), (254, false)],
  [(241, false), (255, false)],
  [(241, false), (261, false)],
  [(94, false), (115, false)],
  [(241, false), (262, false)],
  [(94, false), (116, false)],
  [(241, false), (263, false)],
  [(94, false), (117, false)],
  [(241, false), (264, false)],
  [(241, false), (265, false)],
  [(241, false), (271, false)],
  [(241, false), (272, false)],
  [(241, false), (273, false)],
  [(241, false), (274, false)],
  [(95, false), (96, false)],
  [(242, false), (243, false)],
  [(95, false), (97, false)],
  [(242, false), (244, false)],
  [(242, false), (245, false)],
  [(242, false), (251, false)],
  [(95, false), (105, false)],
  [(242, false), (252, false)],
  [(95, false), (106, false)],
  [(242, false), (253, false)],
  [(95, false), (107, false)],
  [(242, false), (254, false)],
  [(95, false), (108, false)],
  [(242, false), (255, false)],
  [(242, false), (256, false)],
  [(242, false), (262, false)],
  [(95, false), (116, false)],
  [(242, false), (263, false)],
  [(95, false), (117, false)],
  [(242, false), (264, false)],
  [(95, false), (118, false)],
  [(242, false), (265, false)],
  [(242, false), (266, false)],
  [(242, false), (272, false)],
  [(242, false), (273, false)],
  [(242, false), (274, false)],
  [(242, false), (275, false)],
  [(96, false), (97, false)],
  [(243, false), (244, false)],
  [(96, false), (98, false)],
  [(243, false), (245, false)],
  [(243, false), (246, false)],
  [(243, false), (252, false)],
  [(96, false), (106, false)],
  [(243, false), (253, false)],
  [(96, false), (107, false)],
  [(243, false), (254, false)],
  [(96, false), (108, false)],
  [(243, false), (255, false)],
  [(96, false), (109, false)],
  [(243, false), (256, false)],
  [(243, false), (257, false)],
  [(243, false), (263, false)],
  [(96, false), (117, false)],
  [(243, false), (264, false)],
  [(96, false), (118, false)],
  [(243, false), (265, false)],
  [(96, false), (119, false)],
  [(243, false), (266, false)],
  [(243, false), (267, false)]
]

private def shot23_R5ClauseChunk39 : Array (CNF.Clause Nat) := #[
  [(243, false), (273, false)],
  [(243, false), (274, false)],
  [(243, false), (275, false)],
  [(243, false), (276, false)],
  [(97, false), (98, false)],
  [(244, false), (245, false)],
  [(97, false), (99, false)],
  [(244, false), (246, false)],
  [(244, false), (247, false)],
  [(244, false), (253, false)],
  [(97, false), (107, false)],
  [(244, false), (254, false)],
  [(97, false), (108, false)],
  [(244, false), (255, false)],
  [(97, false), (109, false)],
  [(244, false), (256, false)],
  [(97, false), (110, false)],
  [(244, false), (257, false)],
  [(244, false), (258, false)],
  [(244, false), (264, false)],
  [(97, false), (118, false)],
  [(244, false), (265, false)],
  [(97, false), (119, false)],
  [(244, false), (266, false)],
  [(97, false), (120, false)],
  [(244, false), (267, false)],
  [(244, false), (268, false)],
  [(244, false), (274, false)],
  [(244, false), (275, false)],
  [(244, false), (276, false)],
  [(244, false), (277, false)],
  [(98, false), (99, false)],
  [(245, false), (246, false)],
  [(98, false), (100, false)],
  [(245, false), (247, false)],
  [(245, false), (248, false)],
  [(245, false), (254, false)],
  [(98, false), (108, false)],
  [(245, false), (255, false)],
  [(98, false), (109, false)],
  [(245, false), (256, false)],
  [(98, false), (110, false)],
  [(245, false), (257, false)],
  [(98, false), (111, false)],
  [(245, false), (258, false)],
  [(245, false), (259, false)],
  [(245, false), (265, false)],
  [(98, false), (119, false)],
  [(245, false), (266, false)],
  [(98, false), (120, false)],
  [(245, false), (267, false)],
  [(98, false), (121, false)],
  [(245, false), (268, false)],
  [(245, false), (269, false)],
  [(245, false), (275, false)],
  [(245, false), (276, false)],
  [(245, false), (277, false)],
  [(245, false), (278, false)],
  [(99, false), (100, false)],
  [(246, false), (247, false)],
  [(99, false), (101, false)],
  [(246, false), (248, false)],
  [(246, false), (255, false)],
  [(99, false), (109, false)]
]

private def shot23_R5ClauseChunk40 : Array (CNF.Clause Nat) := #[
  [(246, false), (256, false)],
  [(99, false), (110, false)],
  [(246, false), (257, false)],
  [(99, false), (111, false)],
  [(246, false), (258, false)],
  [(99, false), (112, false)],
  [(246, false), (259, false)],
  [(246, false), (266, false)],
  [(99, false), (120, false)],
  [(246, false), (267, false)],
  [(99, false), (121, false)],
  [(246, false), (268, false)],
  [(99, false), (122, false)],
  [(246, false), (269, false)],
  [(246, false), (276, false)],
  [(246, false), (277, false)],
  [(246, false), (278, false)],
  [(100, false), (101, false)],
  [(247, false), (248, false)],
  [(247, false), (256, false)],
  [(100, false), (110, false)],
  [(247, false), (257, false)],
  [(100, false), (111, false)],
  [(247, false), (258, false)],
  [(100, false), (112, false)],
  [(247, false), (259, false)],
  [(247, false), (267, false)],
  [(100, false), (121, false)],
  [(247, false), (268, false)],
  [(100, false), (122, false)],
  [(247, false), (269, false)],
  [(247, false), (277, false)],
  [(247, false), (278, false)],
  [(248, false), (257, false)],
  [(101, false), (111, false)],
  [(248, false), (258, false)],
  [(101, false), (112, false)],
  [(248, false), (259, false)],
  [(248, false), (268, false)],
  [(101, false), (122, false)],
  [(248, false), (269, false)],
  [(248, false), (278, false)],
  [(102, false), (103, false)],
  [(249, false), (250, false)],
  [(102, false), (104, false)],
  [(249, false), (251, false)],
  [(249, false), (252, false)],
  [(102, false), (113, false)],
  [(249, false), (260, false)],
  [(102, false), (114, false)],
  [(249, false), (261, false)],
  [(249, false), (262, false)],
  [(102, false), (123, false)],
  [(249, false), (270, false)],
  [(249, false), (271, false)],
  [(249, false), (279, false)],
  [(103, false), (104, false)],
  [(250, false), (251, false)],
  [(103, false), (105, false)],
  [(250, false), (252, false)],
  [(250, false), (253, false)],
  [(103, false), (113, false)],
  [(250, false), (260, false)],
  [(103, false), (114, false)]
]

private def shot23_R5ClauseChunk41 : Array (CNF.Clause Nat) := #[
  [(250, false), (261, false)],
  [(103, false), (115, false)],
  [(250, false), (262, false)],
  [(250, false), (263, false)],
  [(103, false), (123, false)],
  [(250, false), (270, false)],
  [(103, false), (124, false)],
  [(250, false), (271, false)],
  [(250, false), (272, false)],
  [(250, false), (279, false)],
  [(250, false), (280, false)],
  [(104, false), (105, false)],
  [(251, false), (252, false)],
  [(104, false), (106, false)],
  [(251, false), (253, false)],
  [(251, false), (254, false)],
  [(104, false), (113, false)],
  [(251, false), (260, false)],
  [(104, false), (114, false)],
  [(251, false), (261, false)],
  [(104, false), (115, false)],
  [(251, false), (262, false)],
  [(104, false), (116, false)],
  [(251, false), (263, false)],
  [(251, false), (264, false)],
  [(104, false), (123, false)],
  [(251, false), (270, false)],
  [(104, false), (124, false)],
  [(251, false), (271, false)],
  [(104, false), (125, false)],
  [(251, false), (272, false)],
  [(251, false), (273, false)],
  [(251, false), (279, false)],
  [(251, false), (280, false)],
  [(251, false), (281, false)],
  [(105, false), (106, false)],
  [(252, false), (253, false)],
  [(105, false), (107, false)],
  [(252, false), (254, false)],
  [(252, false), (255, false)],
  [(252, false), (260, false)],
  [(105, false), (114, false)],
  [(252, false), (261, false)],
  [(105, false), (115, false)],
  [(252, false), (262, false)],
  [(105, false), (116, false)],
  [(252, false), (263, false)],
  [(105, false), (117, false)],
  [(252, false), (264, false)],
  [(252, false), (265, false)],
  [(252, false), (270, false)],
  [(105, false), (124, false)],
  [(252, false), (271, false)],
  [(105, false), (125, false)],
  [(252, false), (272, false)],
  [(105, false), (126, false)],
  [(252, false), (273, false)],
  [(252, false), (274, false)],
  [(252, false), (279, false)],
  [(252, false), (280, false)],
  [(252, false), (281, false)],
  [(252, false), (282, false)],
  [(106, false), (107, false)],
  [(253, false), (254, false)]
]

private def shot23_R5ClauseChunk42 : Array (CNF.Clause Nat) := #[
  [(106, false), (108, false)],
  [(253, false), (255, false)],
  [(253, false), (256, false)],
  [(253, false), (261, false)],
  [(106, false), (115, false)],
  [(253, false), (262, false)],
  [(106, false), (116, false)],
  [(253, false), (263, false)],
  [(106, false), (117, false)],
  [(253, false), (264, false)],
  [(106, false), (118, false)],
  [(253, false), (265, false)],
  [(253, false), (266, false)],
  [(253, false), (271, false)],
  [(106, false), (125, false)],
  [(253, false), (272, false)],
  [(106, false), (126, false)],
  [(253, false), (273, false)],
  [(106, false), (127, false)],
  [(253, false), (274, false)],
  [(253, false), (275, false)],
  [(253, false), (280, false)],
  [(253, false), (281, false)],
  [(253, false), (282, false)],
  [(253, false), (283, false)],
  [(107, false), (108, false)],
  [(254, false), (255, false)],
  [(107, false), (109, false)],
  [(254, false), (256, false)],
  [(254, false), (257, false)],
  [(254, false), (262, false)],
  [(107, false), (116, false)],
  [(254, false), (263, false)],
  [(107, false), (117, false)],
  [(254, false), (264, false)],
  [(107, false), (118, false)],
  [(254, false), (265, false)],
  [(107, false), (119, false)],
  [(254, false), (266, false)],
  [(254, false), (267, false)],
  [(254, false), (272, false)],
  [(107, false), (126, false)],
  [(254, false), (273, false)],
  [(107, false), (127, false)],
  [(254, false), (274, false)],
  [(107, false), (128, false)],
  [(254, false), (275, false)],
  [(254, false), (276, false)],
  [(254, false), (281, false)],
  [(254, false), (282, false)],
  [(254, false), (283, false)],
  [(254, false), (284, false)],
  [(108, false), (109, false)],
  [(255, false), (256, false)],
  [(108, false), (110, false)],
  [(255, false), (257, false)],
  [(255, false), (258, false)],
  [(255, false), (263, false)],
  [(108, false), (117, false)],
  [(255, false), (264, false)],
  [(108, false), (118, false)],
  [(255, false), (265, false)],
  [(108, false), (119, false)],
  [(255, false), (266, false)]
]

private def shot23_R5ClauseChunk43 : Array (CNF.Clause Nat) := #[
  [(108, false), (120, false)],
  [(255, false), (267, false)],
  [(255, false), (268, false)],
  [(255, false), (273, false)],
  [(108, false), (127, false)],
  [(255, false), (274, false)],
  [(108, false), (128, false)],
  [(255, false), (275, false)],
  [(108, false), (129, false)],
  [(255, false), (276, false)],
  [(255, false), (277, false)],
  [(255, false), (282, false)],
  [(255, false), (283, false)],
  [(255, false), (284, false)],
  [(255, false), (285, false)],
  [(109, false), (110, false)],
  [(256, false), (257, false)],
  [(109, false), (111, false)],
  [(256, false), (258, false)],
  [(256, false), (259, false)],
  [(256, false), (264, false)],
  [(109, false), (118, false)],
  [(256, false), (265, false)],
  [(109, false), (119, false)],
  [(256, false), (266, false)],
  [(109, false), (120, false)],
  [(256, false), (267, false)],
  [(109, false), (121, false)],
  [(256, false), (268, false)],
  [(256, false), (269, false)],
  [(256, false), (274, false)],
  [(109, false), (128, false)],
  [(256, false), (275, false)],
  [(109, false), (129, false)],
  [(256, false), (276, false)],
  [(109, false), (130, false)],
  [(256, false), (277, false)],
  [(256, false), (278, false)],
  [(256, false), (283, false)],
  [(256, false), (284, false)],
  [(256, false), (285, false)],
  [(256, false), (286, false)],
  [(110, false), (111, false)],
  [(257, false), (258, false)],
  [(110, false), (112, false)],
  [(257, false), (259, false)],
  [(257, false), (265, false)],
  [(110, false), (119, false)],
  [(257, false), (266, false)],
  [(110, false), (120, false)],
  [(257, false), (267, false)],
  [(110, false), (121, false)],
  [(257, false), (268, false)],
  [(110, false), (122, false)],
  [(257, false), (269, false)],
  [(257, false), (275, false)],
  [(110, false), (129, false)],
  [(257, false), (276, false)],
  [(110, false), (130, false)],
  [(257, false), (277, false)],
  [(110, false), (131, false)],
  [(257, false), (278, false)],
  [(257, false), (284, false)],
  [(257, false), (285, false)]
]

private def shot23_R5ClauseChunk44 : Array (CNF.Clause Nat) := #[
  [(257, false), (286, false)],
  [(111, false), (112, false)],
  [(258, false), (259, false)],
  [(258, false), (266, false)],
  [(111, false), (120, false)],
  [(258, false), (267, false)],
  [(111, false), (121, false)],
  [(258, false), (268, false)],
  [(111, false), (122, false)],
  [(258, false), (269, false)],
  [(258, false), (276, false)],
  [(111, false), (130, false)],
  [(258, false), (277, false)],
  [(111, false), (131, false)],
  [(258, false), (278, false)],
  [(258, false), (285, false)],
  [(258, false), (286, false)],
  [(259, false), (267, false)],
  [(112, false), (121, false)],
  [(259, false), (268, false)],
  [(112, false), (122, false)],
  [(259, false), (269, false)],
  [(259, false), (277, false)],
  [(112, false), (131, false)],
  [(259, false), (278, false)],
  [(259, false), (286, false)],
  [(113, false), (114, false)],
  [(260, false), (261, false)],
  [(113, false), (115, false)],
  [(260, false), (262, false)],
  [(260, false), (263, false)],
  [(113, false), (123, false)],
  [(260, false), (270, false)],
  [(113, false), (124, false)],
  [(260, false), (271, false)],
  [(260, false), (272, false)],
  [(113, false), (132, false)],
  [(260, false), (279, false)],
  [(260, false), (280, false)],
  [(260, false), (287, false)],
  [(114, false), (115, false)],
  [(261, false), (262, false)],
  [(114, false), (116, false)],
  [(261, false), (263, false)],
  [(261, false), (264, false)],
  [(114, false), (123, false)],
  [(261, false), (270, false)],
  [(114, false), (124, false)],
  [(261, false), (271, false)],
  [(114, false), (125, false)],
  [(261, false), (272, false)],
  [(261, false), (273, false)],
  [(114, false), (132, false)],
  [(261, false), (279, false)],
  [(114, false), (133, false)],
  [(261, false), (280, false)],
  [(261, false), (281, false)],
  [(261, false), (287, false)],
  [(261, false), (288, false)],
  [(115, false), (116, false)],
  [(262, false), (263, false)],
  [(115, false), (117, false)],
  [(262, false), (264, false)],
  [(262, false), (265, false)]
]

private def shot23_R5ClauseChunk45 : Array (CNF.Clause Nat) := #[
  [(115, false), (123, false)],
  [(262, false), (270, false)],
  [(115, false), (124, false)],
  [(262, false), (271, false)],
  [(115, false), (125, false)],
  [(262, false), (272, false)],
  [(115, false), (126, false)],
  [(262, false), (273, false)],
  [(262, false), (274, false)],
  [(115, false), (132, false)],
  [(262, false), (279, false)],
  [(115, false), (133, false)],
  [(262, false), (280, false)],
  [(115, false), (134, false)],
  [(262, false), (281, false)],
  [(262, false), (282, false)],
  [(262, false), (287, false)],
  [(262, false), (288, false)],
  [(262, false), (289, false)],
  [(116, false), (117, false)],
  [(263, false), (264, false)],
  [(116, false), (118, false)],
  [(263, false), (265, false)],
  [(263, false), (266, false)],
  [(263, false), (270, false)],
  [(116, false), (124, false)],
  [(263, false), (271, false)],
  [(116, false), (125, false)],
  [(263, false), (272, false)],
  [(116, false), (126, false)],
  [(263, false), (273, false)],
  [(116, false), (127, false)],
  [(263, false), (274, false)],
  [(263, false), (275, false)],
  [(263, false), (279, false)],
  [(116, false), (133, false)],
  [(263, false), (280, false)],
  [(116, false), (134, false)],
  [(263, false), (281, false)],
  [(116, false), (135, false)],
  [(263, false), (282, false)],
  [(263, false), (283, false)],
  [(263, false), (287, false)],
  [(263, false), (288, false)],
  [(263, false), (289, false)],
  [(263, false), (290, false)],
  [(117, false), (118, false)],
  [(264, false), (265, false)],
  [(117, false), (119, false)],
  [(264, false), (266, false)],
  [(264, false), (267, false)],
  [(264, false), (271, false)],
  [(117, false), (125, false)],
  [(264, false), (272, false)],
  [(117, false), (126, false)],
  [(264, false), (273, false)],
  [(117, false), (127, false)],
  [(264, false), (274, false)],
  [(117, false), (128, false)],
  [(264, false), (275, false)],
  [(264, false), (276, false)],
  [(264, false), (280, false)],
  [(117, false), (134, false)],
  [(264, false), (281, false)]
]

private def shot23_R5ClauseChunk46 : Array (CNF.Clause Nat) := #[
  [(117, false), (135, false)],
  [(264, false), (282, false)],
  [(117, false), (136, false)],
  [(264, false), (283, false)],
  [(264, false), (284, false)],
  [(264, false), (288, false)],
  [(264, false), (289, false)],
  [(264, false), (290, false)],
  [(264, false), (291, false)],
  [(118, false), (119, false)],
  [(265, false), (266, false)],
  [(118, false), (120, false)],
  [(265, false), (267, false)],
  [(265, false), (268, false)],
  [(265, false), (272, false)],
  [(118, false), (126, false)],
  [(265, false), (273, false)],
  [(118, false), (127, false)],
  [(265, false), (274, false)],
  [(118, false), (128, false)],
  [(265, false), (275, false)],
  [(118, false), (129, false)],
  [(265, false), (276, false)],
  [(265, false), (277, false)],
  [(265, false), (281, false)],
  [(118, false), (135, false)],
  [(265, false), (282, false)],
  [(118, false), (136, false)],
  [(265, false), (283, false)],
  [(118, false), (137, false)],
  [(265, false), (284, false)],
  [(265, false), (285, false)],
  [(265, false), (289, false)],
  [(265, false), (290, false)],
  [(265, false), (291, false)],
  [(265, false), (292, false)],
  [(119, false), (120, false)],
  [(266, false), (267, false)],
  [(119, false), (121, false)],
  [(266, false), (268, false)],
  [(266, false), (269, false)],
  [(266, false), (273, false)],
  [(119, false), (127, false)],
  [(266, false), (274, false)],
  [(119, false), (128, false)],
  [(266, false), (275, false)],
  [(119, false), (129, false)],
  [(266, false), (276, false)],
  [(119, false), (130, false)],
  [(266, false), (277, false)],
  [(266, false), (278, false)],
  [(266, false), (282, false)],
  [(119, false), (136, false)],
  [(266, false), (283, false)],
  [(119, false), (137, false)],
  [(266, false), (284, false)],
  [(119, false), (138, false)],
  [(266, false), (285, false)],
  [(266, false), (286, false)],
  [(266, false), (290, false)],
  [(266, false), (291, false)],
  [(266, false), (292, false)],
  [(266, false), (293, false)],
  [(120, false), (121, false)]
]

private def shot23_R5ClauseChunk47 : Array (CNF.Clause Nat) := #[
  [(267, false), (268, false)],
  [(120, false), (122, false)],
  [(267, false), (269, false)],
  [(267, false), (274, false)],
  [(120, false), (128, false)],
  [(267, false), (275, false)],
  [(120, false), (129, false)],
  [(267, false), (276, false)],
  [(120, false), (130, false)],
  [(267, false), (277, false)],
  [(120, false), (131, false)],
  [(267, false), (278, false)],
  [(267, false), (283, false)],
  [(120, false), (137, false)],
  [(267, false), (284, false)],
  [(120, false), (138, false)],
  [(267, false), (285, false)],
  [(120, false), (139, false)],
  [(267, false), (286, false)],
  [(267, false), (291, false)],
  [(267, false), (292, false)],
  [(267, false), (293, false)],
  [(121, false), (122, false)],
  [(268, false), (269, false)],
  [(268, false), (275, false)],
  [(121, false), (129, false)],
  [(268, false), (276, false)],
  [(121, false), (130, false)],
  [(268, false), (277, false)],
  [(121, false), (131, false)],
  [(268, false), (278, false)],
  [(268, false), (284, false)],
  [(121, false), (138, false)],
  [(268, false), (285, false)],
  [(121, false), (139, false)],
  [(268, false), (286, false)],
  [(268, false), (292, false)],
  [(268, false), (293, false)],
  [(269, false), (276, false)],
  [(122, false), (130, false)],
  [(269, false), (277, false)],
  [(122, false), (131, false)],
  [(269, false), (278, false)],
  [(269, false), (285, false)],
  [(122, false), (139, false)],
  [(269, false), (286, false)],
  [(269, false), (293, false)],
  [(123, false), (124, false)],
  [(270, false), (271, false)],
  [(123, false), (125, false)],
  [(270, false), (272, false)],
  [(270, false), (273, false)],
  [(123, false), (132, false)],
  [(270, false), (279, false)],
  [(123, false), (133, false)],
  [(270, false), (280, false)],
  [(270, false), (281, false)],
  [(123, false), (140, false)],
  [(270, false), (287, false)],
  [(270, false), (288, false)],
  [(124, false), (125, false)],
  [(271, false), (272, false)],
  [(124, false), (126, false)],
  [(271, false), (273, false)]
]

private def shot23_R5ClauseChunk48 : Array (CNF.Clause Nat) := #[
  [(271, false), (274, false)],
  [(124, false), (132, false)],
  [(271, false), (279, false)],
  [(124, false), (133, false)],
  [(271, false), (280, false)],
  [(124, false), (134, false)],
  [(271, false), (281, false)],
  [(271, false), (282, false)],
  [(124, false), (140, false)],
  [(271, false), (287, false)],
  [(124, false), (141, false)],
  [(271, false), (288, false)],
  [(271, false), (289, false)],
  [(125, false), (126, false)],
  [(272, false), (273, false)],
  [(125, false), (127, false)],
  [(272, false), (274, false)],
  [(272, false), (275, false)],
  [(125, false), (132, false)],
  [(272, false), (279, false)],
  [(125, false), (133, false)],
  [(272, false), (280, false)],
  [(125, false), (134, false)],
  [(272, false), (281, false)],
  [(125, false), (135, false)],
  [(272, false), (282, false)],
  [(272, false), (283, false)],
  [(125, false), (140, false)],
  [(272, false), (287, false)],
  [(125, false), (141, false)],
  [(272, false), (288, false)],
  [(125, false), (142, false)],
  [(272, false), (289, false)],
  [(272, false), (290, false)],
  [(126, false), (127, false)],
  [(273, false), (274, false)],
  [(126, false), (128, false)],
  [(273, false), (275, false)],
  [(273, false), (276, false)],
  [(273, false), (279, false)],
  [(126, false), (133, false)],
  [(273, false), (280, false)],
  [(126, false), (134, false)],
  [(273, false), (281, false)],
  [(126, false), (135, false)],
  [(273, false), (282, false)],
  [(126, false), (136, false)],
  [(273, false), (283, false)],
  [(273, false), (284, false)],
  [(273, false), (287, false)],
  [(126, false), (141, false)],
  [(273, false), (288, false)],
  [(126, false), (142, false)],
  [(273, false), (289, false)],
  [(126, false), (143, false)],
  [(273, false), (290, false)],
  [(273, false), (291, false)],
  [(127, false), (128, false)],
  [(274, false), (275, false)],
  [(127, false), (129, false)],
  [(274, false), (276, false)],
  [(274, false), (277, false)],
  [(274, false), (280, false)],
  [(127, false), (134, false)]
]

private def shot23_R5ClauseChunk49 : Array (CNF.Clause Nat) := #[
  [(274, false), (281, false)],
  [(127, false), (135, false)],
  [(274, false), (282, false)],
  [(127, false), (136, false)],
  [(274, false), (283, false)],
  [(127, false), (137, false)],
  [(274, false), (284, false)],
  [(274, false), (285, false)],
  [(274, false), (288, false)],
  [(127, false), (142, false)],
  [(274, false), (289, false)],
  [(127, false), (143, false)],
  [(274, false), (290, false)],
  [(127, false), (144, false)],
  [(274, false), (291, false)],
  [(274, false), (292, false)],
  [(128, false), (129, false)],
  [(275, false), (276, false)],
  [(128, false), (130, false)],
  [(275, false), (277, false)],
  [(275, false), (278, false)],
  [(275, false), (281, false)],
  [(128, false), (135, false)],
  [(275, false), (282, false)],
  [(128, false), (136, false)],
  [(275, false), (283, false)],
  [(128, false), (137, false)],
  [(275, false), (284, false)],
  [(128, false), (138, false)],
  [(275, false), (285, false)],
  [(275, false), (286, false)],
  [(275, false), (289, false)],
  [(128, false), (143, false)],
  [(275, false), (290, false)],
  [(128, false), (144, false)],
  [(275, false), (291, false)],
  [(128, false), (145, false)],
  [(275, false), (292, false)],
  [(275, false), (293, false)],
  [(129, false), (130, false)],
  [(276, false), (277, false)],
  [(129, false), (131, false)],
  [(276, false), (278, false)],
  [(276, false), (282, false)],
  [(129, false), (136, false)],
  [(276, false), (283, false)],
  [(129, false), (137, false)],
  [(276, false), (284, false)],
  [(129, false), (138, false)],
  [(276, false), (285, false)],
  [(129, false), (139, false)],
  [(276, false), (286, false)],
  [(276, false), (290, false)],
  [(129, false), (144, false)],
  [(276, false), (291, false)],
  [(129, false), (145, false)],
  [(276, false), (292, false)],
  [(129, false), (146, false)],
  [(276, false), (293, false)],
  [(130, false), (131, false)],
  [(277, false), (278, false)],
  [(277, false), (283, false)],
  [(130, false), (137, false)],
  [(277, false), (284, false)]
]

private def shot23_R5ClauseChunk50 : Array (CNF.Clause Nat) := #[
  [(130, false), (138, false)],
  [(277, false), (285, false)],
  [(130, false), (139, false)],
  [(277, false), (286, false)],
  [(277, false), (291, false)],
  [(130, false), (145, false)],
  [(277, false), (292, false)],
  [(130, false), (146, false)],
  [(277, false), (293, false)],
  [(278, false), (284, false)],
  [(131, false), (138, false)],
  [(278, false), (285, false)],
  [(131, false), (139, false)],
  [(278, false), (286, false)],
  [(278, false), (292, false)],
  [(131, false), (146, false)],
  [(278, false), (293, false)],
  [(132, false), (133, false)],
  [(279, false), (280, false)],
  [(132, false), (134, false)],
  [(279, false), (281, false)],
  [(279, false), (282, false)],
  [(132, false), (140, false)],
  [(279, false), (287, false)],
  [(132, false), (141, false)],
  [(279, false), (288, false)],
  [(279, false), (289, false)],
  [(133, false), (134, false)],
  [(280, false), (281, false)],
  [(133, false), (135, false)],
  [(280, false), (282, false)],
  [(280, false), (283, false)],
  [(133, false), (140, false)],
  [(280, false), (287, false)],
  [(133, false), (141, false)],
  [(280, false), (288, false)],
  [(133, false), (142, false)],
  [(280, false), (289, false)],
  [(280, false), (290, false)],
  [(134, false), (135, false)],
  [(281, false), (282, false)],
  [(134, false), (136, false)],
  [(281, false), (283, false)],
  [(281, false), (284, false)],
  [(134, false), (140, false)],
  [(281, false), (287, false)],
  [(134, false), (141, false)],
  [(281, false), (288, false)],
  [(134, false), (142, false)],
  [(281, false), (289, false)],
  [(134, false), (143, false)],
  [(281, false), (290, false)],
  [(281, false), (291, false)],
  [(135, false), (136, false)],
  [(282, false), (283, false)],
  [(135, false), (137, false)],
  [(282, false), (284, false)],
  [(282, false), (285, false)],
  [(282, false), (287, false)],
  [(135, false), (141, false)],
  [(282, false), (288, false)],
  [(135, false), (142, false)],
  [(282, false), (289, false)],
  [(135, false), (143, false)]
]

private def shot23_R5ClauseChunk51 : Array (CNF.Clause Nat) := #[
  [(282, false), (290, false)],
  [(135, false), (144, false)],
  [(282, false), (291, false)],
  [(282, false), (292, false)],
  [(136, false), (137, false)],
  [(283, false), (284, false)],
  [(136, false), (138, false)],
  [(283, false), (285, false)],
  [(283, false), (286, false)],
  [(283, false), (288, false)],
  [(136, false), (142, false)],
  [(283, false), (289, false)],
  [(136, false), (143, false)],
  [(283, false), (290, false)],
  [(136, false), (144, false)],
  [(283, false), (291, false)],
  [(136, false), (145, false)],
  [(283, false), (292, false)],
  [(283, false), (293, false)],
  [(137, false), (138, false)],
  [(284, false), (285, false)],
  [(137, false), (139, false)],
  [(284, false), (286, false)],
  [(284, false), (289, false)],
  [(137, false), (143, false)],
  [(284, false), (290, false)],
  [(137, false), (144, false)],
  [(284, false), (291, false)],
  [(137, false), (145, false)],
  [(284, false), (292, false)],
  [(137, false), (146, false)],
  [(284, false), (293, false)],
  [(138, false), (139, false)],
  [(285, false), (286, false)],
  [(285, false), (290, false)],
  [(138, false), (144, false)],
  [(285, false), (291, false)],
  [(138, false), (145, false)],
  [(285, false), (292, false)],
  [(138, false), (146, false)],
  [(285, false), (293, false)],
  [(286, false), (291, false)],
  [(139, false), (145, false)],
  [(286, false), (292, false)],
  [(139, false), (146, false)],
  [(286, false), (293, false)],
  [(140, false), (141, false)],
  [(287, false), (288, false)],
  [(140, false), (142, false)],
  [(287, false), (289, false)],
  [(287, false), (290, false)],
  [(141, false), (142, false)],
  [(288, false), (289, false)],
  [(141, false), (143, false)],
  [(288, false), (290, false)],
  [(288, false), (291, false)],
  [(142, false), (143, false)],
  [(289, false), (290, false)],
  [(142, false), (144, false)],
  [(289, false), (291, false)],
  [(289, false), (292, false)],
  [(143, false), (144, false)],
  [(290, false), (291, false)],
  [(143, false), (145, false)]
]

private def shot23_R5ClauseChunk52 : Array (CNF.Clause Nat) := #[
  [(290, false), (292, false)],
  [(290, false), (293, false)],
  [(144, false), (145, false)],
  [(291, false), (292, false)],
  [(144, false), (146, false)],
  [(291, false), (293, false)],
  [(145, false), (146, false)],
  [(292, false), (293, false)],
  [(0, true), (1, true), (8, true), (9, true), (10, true), (18, true), (19, true)],
  [(147, true), (148, true), (149, true), (155, true), (156, true), (157, true), (158, true), (165, true), (166, true), (167, true), (176, true), (177, true)],
  [(1, true), (2, true), (9, true), (10, true), (11, true), (19, true), (20, true)],
  [(148, true), (149, true), (150, true), (156, true), (157, true), (158, true), (159, true), (166, true), (167, true), (168, true), (177, true), (178, true)],
  [(2, true), (3, true), (10, true), (11, true), (12, true), (20, true), (21, true)],
  [(149, true), (150, true), (151, true), (157, true), (158, true), (159, true), (160, true), (167, true), (168, true), (169, true), (178, true), (179, true)],
  [(3, true), (4, true), (11, true), (12, true), (13, true), (21, true), (22, true)],
  [(150, true), (151, true), (152, true), (158, true), (159, true), (160, true), (161, true), (168, true), (169, true), (170, true), (179, true), (180, true)],
  [(4, true), (5, true), (12, true), (13, true), (14, true), (22, true), (23, true)],
  [(151, true), (152, true), (153, true), (159, true), (160, true), (161, true), (162, true), (169, true), (170, true), (171, true), (180, true), (181, true)],
  [(5, true), (6, true), (13, true), (14, true), (15, true), (23, true), (24, true)],
  [(152, true), (153, true), (154, true), (160, true), (161, true), (162, true), (163, true), (170, true), (171, true), (172, true), (181, true), (182, true)],
  [(8, true), (9, true), (17, true), (18, true), (19, true), (28, true), (29, true)],
  [(155, true), (156, true), (157, true), (164, true), (165, true), (166, true), (167, true), (175, true), (176, true), (177, true), (187, true), (188, true)],
  [(9, true), (10, true), (18, true), (19, true), (20, true), (29, true), (30, true)],
  [(156, true), (157, true), (158, true), (165, true), (166, true), (167, true), (168, true), (176, true), (177, true), (178, true), (188, true), (189, true)],
  [(10, true), (11, true), (19, true), (20, true), (21, true), (30, true), (31, true)],
  [(157, true), (158, true), (159, true), (166, true), (167, true), (168, true), (169, true), (177, true), (178, true), (179, true), (189, true), (190, true)],
  [(11, true), (12, true), (20, true), (21, true), (22, true), (31, true), (32, true)],
  [(158, true), (159, true), (160, true), (167, true), (168, true), (169, true), (170, true), (178, true), (179, true), (180, true), (190, true), (191, true)],
  [(12, true), (13, true), (21, true), (22, true), (23, true), (32, true), (33, true)],
  [(159, true), (160, true), (161, true), (168, true), (169, true), (170, true), (171, true), (179, true), (180, true), (181, true), (191, true), (192, true)],
  [(13, true), (14, true), (22, true), (23, true), (24, true), (33, true), (34, true)],
  [(160, true), (161, true), (162, true), (169, true), (170, true), (171, true), (172, true), (180, true), (181, true), (182, true), (192, true), (193, true)],
  [(14, true), (15, true), (23, true), (24, true), (25, true), (34, true), (35, true)],
  [(161, true), (162, true), (163, true), (170, true), (171, true), (172, true), (173, true), (181, true), (182, true), (183, true), (193, true), (194, true)],
  [(17, true), (18, true), (27, true), (28, true), (29, true), (39, true), (40, true)],
  [(164, true), (165, true), (166, true), (174, true), (175, true), (176, true), (177, true), (186, true), (187, true), (188, true), (199, true), (200, true)],
  [(18, true), (19, true), (28, true), (29, true), (30, true), (40, true), (41, true)],
  [(165, true), (166, true), (167, true), (175, true), (176, true), (177, true), (178, true), (187, true), (188, true), (189, true), (200, true), (201, true)],
  [(19, true), (20, true), (29, true), (30, true), (31, true), (41, true), (42, true)],
  [(166, true), (167, true), (168, true), (176, true), (177, true), (178, true), (179, true), (188, true), (189, true), (190, true), (201, true), (202, true)],
  [(20, true), (21, true), (30, true), (31, true), (32, true), (42, true), (43, true)],
  [(167, true), (168, true), (169, true), (177, true), (178, true), (179, true), (180, true), (189, true), (190, true), (191, true), (202, true), (203, true)],
  [(21, true), (22, true), (31, true), (32, true), (33, true), (43, true), (44, true)],
  [(168, true), (169, true), (170, true), (178, true), (179, true), (180, true), (181, true), (190, true), (191, true), (192, true), (203, true), (204, true)],
  [(22, true), (23, true), (32, true), (33, true), (34, true), (44, true), (45, true)],
  [(169, true), (170, true), (171, true), (179, true), (180, true), (181, true), (182, true), (191, true), (192, true), (193, true), (204, true), (205, true)],
  [(23, true), (24, true), (33, true), (34, true), (35, true), (45, true), (46, true)],
  [(170, true), (171, true), (172, true), (180, true), (181, true), (182, true), (183, true), (192, true), (193, true), (194, true), (205, true), (206, true)],
  [(24, true), (25, true), (34, true), (35, true), (36, true), (46, true), (47, true)],
  [(171, true), (172, true), (173, true), (181, true), (182, true), (183, true), (184, true), (193, true), (194, true), (195, true), (206, true), (207, true)],
  [(27, true), (28, true), (38, true), (39, true), (40, true), (51, true), (52, true)],
  [(174, true), (175, true), (176, true), (185, true), (186, true), (187, true), (188, true), (198, true), (199, true), (200, true), (212, true), (213, true)],
  [(28, true), (29, true), (39, true), (40, true), (41, true), (52, true), (53, true)],
  [(175, true), (176, true), (177, true), (186, true), (187, true), (188, true), (189, true), (199, true), (200, true), (201, true), (213, true), (214, true)],
  [(29, true), (30, true), (40, true), (41, true), (42, true), (53, true), (54, true)],
  [(176, true), (177, true), (178, true), (187, true), (188, true), (189, true), (190, true), (200, true), (201, true), (202, true), (214, true), (215, true)],
  [(30, true), (31, true), (41, true), (42, true), (43, true), (54, true), (55, true)],
  [(177, true), (178, true), (179, true), (188, true), (189, true), (190, true), (191, true), (201, true), (202, true), (203, true), (215, true), (216, true)],
  [(31, true), (32, true), (42, true), (43, true), (44, true), (55, true), (56, true)],
  [(178, true), (179, true), (180, true), (189, true), (190, true), (191, true), (192, true), (202, true), (203, true), (204, true), (216, true), (217, true)],
  [(32, true), (33, true), (43, true), (44, true), (45, true), (56, true), (57, true)],
  [(179, true), (180, true), (181, true), (190, true), (191, true), (192, true), (193, true), (203, true), (204, true), (205, true), (217, true), (218, true)],
  [(33, true), (34, true), (44, true), (45, true), (46, true), (57, true), (58, true)],
  [(180, true), (181, true), (182, true), (191, true), (192, true), (193, true), (194, true), (204, true), (205, true), (206, true), (218, true), (219, true)]
]

private def shot23_R5ClauseChunk53 : Array (CNF.Clause Nat) := #[
  [(34, true), (35, true), (45, true), (46, true), (47, true), (58, true), (59, true)],
  [(181, true), (182, true), (183, true), (192, true), (193, true), (194, true), (195, true), (205, true), (206, true), (207, true), (219, true), (220, true)],
  [(35, true), (36, true), (46, true), (47, true), (48, true), (59, true), (60, true)],
  [(182, true), (183, true), (184, true), (193, true), (194, true), (195, true), (196, true), (206, true), (207, true), (208, true), (220, true), (221, true)],
  [(38, true), (39, true), (50, true), (51, true), (52, true), (64, true), (65, true)],
  [(185, true), (186, true), (187, true), (197, true), (198, true), (199, true), (200, true), (211, true), (212, true), (213, true), (225, true), (226, true)],
  [(39, true), (40, true), (51, true), (52, true), (53, true), (65, true), (66, true)],
  [(186, true), (187, true), (188, true), (198, true), (199, true), (200, true), (201, true), (212, true), (213, true), (214, true), (226, true), (227, true)],
  [(40, true), (41, true), (52, true), (53, true), (54, true), (66, true), (67, true)],
  [(187, true), (188, true), (189, true), (199, true), (200, true), (201, true), (202, true), (213, true), (214, true), (215, true), (227, true), (228, true)],
  [(41, true), (42, true), (53, true), (54, true), (55, true), (67, true), (68, true)],
  [(188, true), (189, true), (190, true), (200, true), (201, true), (202, true), (203, true), (214, true), (215, true), (216, true), (228, true), (229, true)],
  [(42, true), (43, true), (54, true), (55, true), (56, true), (68, true), (69, true)],
  [(189, true), (190, true), (191, true), (201, true), (202, true), (203, true), (204, true), (215, true), (216, true), (217, true), (229, true), (230, true)],
  [(43, true), (44, true), (55, true), (56, true), (57, true), (69, true), (70, true)],
  [(190, true), (191, true), (192, true), (202, true), (203, true), (204, true), (205, true), (216, true), (217, true), (218, true), (230, true), (231, true)],
  [(44, true), (45, true), (56, true), (57, true), (58, true), (70, true), (71, true)],
  [(191, true), (192, true), (193, true), (203, true), (204, true), (205, true), (206, true), (217, true), (218, true), (219, true), (231, true), (232, true)],
  [(45, true), (46, true), (57, true), (58, true), (59, true), (71, true), (72, true)],
  [(192, true), (193, true), (194, true), (204, true), (205, true), (206, true), (207, true), (218, true), (219, true), (220, true), (232, true), (233, true)],
  [(46, true), (47, true), (58, true), (59, true), (60, true), (72, true), (73, true)],
  [(193, true), (194, true), (195, true), (205, true), (206, true), (207, true), (208, true), (219, true), (220, true), (221, true), (233, true), (234, true)],
  [(47, true), (48, true), (59, true), (60, true), (61, true), (73, true), (74, true)],
  [(194, true), (195, true), (196, true), (206, true), (207, true), (208, true), (209, true), (220, true), (221, true), (222, true), (234, true), (235, true)],
  [(50, true), (51, true), (63, true), (64, true), (65, true), (77, true), (78, true)],
  [(197, true), (198, true), (199, true), (210, true), (211, true), (212, true), (213, true), (224, true), (225, true), (226, true), (237, true), (238, true)],
  [(51, true), (52, true), (64, true), (65, true), (66, true), (78, true), (79, true)],
  [(198, true), (199, true), (200, true), (211, true), (212, true), (213, true), (214, true), (225, true), (226, true), (227, true), (238, true), (239, true)],
  [(52, true), (53, true), (65, true), (66, true), (67, true), (79, true), (80, true)],
  [(199, true), (200, true), (201, true), (212, true), (213, true), (214, true), (215, true), (226, true), (227, true), (228, true), (239, true), (240, true)],
  [(53, true), (54, true), (66, true), (67, true), (68, true), (80, true), (81, true)],
  [(200, true), (201, true), (202, true), (213, true), (214, true), (215, true), (216, true), (227, true), (228, true), (229, true), (240, true), (241, true)],
  [(54, true), (55, true), (67, true), (68, true), (69, true), (81, true), (82, true)],
  [(201, true), (202, true), (203, true), (214, true), (215, true), (216, true), (217, true), (228, true), (229, true), (230, true), (241, true), (242, true)],
  [(55, true), (56, true), (68, true), (69, true), (70, true), (82, true), (83, true)],
  [(202, true), (203, true), (204, true), (215, true), (216, true), (217, true), (218, true), (229, true), (230, true), (231, true), (242, true), (243, true)],
  [(56, true), (57, true), (69, true), (70, true), (71, true), (83, true), (84, true)],
  [(203, true), (204, true), (205, true), (216, true), (217, true), (218, true), (219, true), (230, true), (231, true), (232, true), (243, true), (244, true)],
  [(57, true), (58, true), (70, true), (71, true), (72, true), (84, true), (85, true)],
  [(204, true), (205, true), (206, true), (217, true), (218, true), (219, true), (220, true), (231, true), (232, true), (233, true), (244, true), (245, true)],
  [(58, true), (59, true), (71, true), (72, true), (73, true), (85, true), (86, true)],
  [(205, true), (206, true), (207, true), (218, true), (219, true), (220, true), (221, true), (232, true), (233, true), (234, true), (245, true), (246, true)],
  [(59, true), (60, true), (72, true), (73, true), (74, true), (86, true), (87, true)],
  [(206, true), (207, true), (208, true), (219, true), (220, true), (221, true), (222, true), (233, true), (234, true), (235, true), (246, true), (247, true)],
  [(60, true), (61, true), (73, true), (74, true), (75, true), (87, true), (88, true)],
  [(207, true), (208, true), (209, true), (220, true), (221, true), (222, true), (223, true), (234, true), (235, true), (236, true), (247, true), (248, true)],
  [(64, true), (65, true), (77, true), (78, true), (79, true), (90, true), (91, true)],
  [(211, true), (212, true), (213, true), (224, true), (225, true), (226, true), (227, true), (237, true), (238, true), (239, true), (249, true), (250, true)],
  [(65, true), (66, true), (78, true), (79, true), (80, true), (91, true), (92, true)],
  [(212, true), (213, true), (214, true), (225, true), (226, true), (227, true), (228, true), (238, true), (239, true), (240, true), (250, true), (251, true)],
  [(66, true), (67, true), (79, true), (80, true), (81, true), (92, true), (93, true)],
  [(213, true), (214, true), (215, true), (226, true), (227, true), (228, true), (229, true), (239, true), (240, true), (241, true), (251, true), (252, true)],
  [(67, true), (68, true), (80, true), (81, true), (82, true), (93, true), (94, true)],
  [(214, true), (215, true), (216, true), (227, true), (228, true), (229, true), (230, true), (240, true), (241, true), (242, true), (252, true), (253, true)],
  [(68, true), (69, true), (81, true), (82, true), (83, true), (94, true), (95, true)],
  [(215, true), (216, true), (217, true), (228, true), (229, true), (230, true), (231, true), (241, true), (242, true), (243, true), (253, true), (254, true)],
  [(69, true), (70, true), (82, true), (83, true), (84, true), (95, true), (96, true)],
  [(216, true), (217, true), (218, true), (229, true), (230, true), (231, true), (232, true), (242, true), (243, true), (244, true), (254, true), (255, true)],
  [(70, true), (71, true), (83, true), (84, true), (85, true), (96, true), (97, true)],
  [(217, true), (218, true), (219, true), (230, true), (231, true), (232, true), (233, true), (243, true), (244, true), (245, true), (255, true), (256, true)],
  [(71, true), (72, true), (84, true), (85, true), (86, true), (97, true), (98, true)],
  [(218, true), (219, true), (220, true), (231, true), (232, true), (233, true), (234, true), (244, true), (245, true), (246, true), (256, true), (257, true)],
  [(72, true), (73, true), (85, true), (86, true), (87, true), (98, true), (99, true)],
  [(219, true), (220, true), (221, true), (232, true), (233, true), (234, true), (235, true), (245, true), (246, true), (247, true), (257, true), (258, true)]
]

private def shot23_R5ClauseChunk54 : Array (CNF.Clause Nat) := #[
  [(73, true), (74, true), (86, true), (87, true), (88, true), (99, true), (100, true)],
  [(220, true), (221, true), (222, true), (233, true), (234, true), (235, true), (236, true), (246, true), (247, true), (248, true), (258, true), (259, true)],
  [(78, true), (79, true), (90, true), (91, true), (92, true), (102, true), (103, true)],
  [(225, true), (226, true), (227, true), (237, true), (238, true), (239, true), (240, true), (249, true), (250, true), (251, true), (260, true), (261, true)],
  [(79, true), (80, true), (91, true), (92, true), (93, true), (103, true), (104, true)],
  [(226, true), (227, true), (228, true), (238, true), (239, true), (240, true), (241, true), (250, true), (251, true), (252, true), (261, true), (262, true)],
  [(80, true), (81, true), (92, true), (93, true), (94, true), (104, true), (105, true)],
  [(227, true), (228, true), (229, true), (239, true), (240, true), (241, true), (242, true), (251, true), (252, true), (253, true), (262, true), (263, true)],
  [(81, true), (82, true), (93, true), (94, true), (95, true), (105, true), (106, true)],
  [(228, true), (229, true), (230, true), (240, true), (241, true), (242, true), (243, true), (252, true), (253, true), (254, true), (263, true), (264, true)],
  [(82, true), (83, true), (94, true), (95, true), (96, true), (106, true), (107, true)],
  [(229, true), (230, true), (231, true), (241, true), (242, true), (243, true), (244, true), (253, true), (254, true), (255, true), (264, true), (265, true)],
  [(83, true), (84, true), (95, true), (96, true), (97, true), (107, true), (108, true)],
  [(230, true), (231, true), (232, true), (242, true), (243, true), (244, true), (245, true), (254, true), (255, true), (256, true), (265, true), (266, true)],
  [(84, true), (85, true), (96, true), (97, true), (98, true), (108, true), (109, true)],
  [(231, true), (232, true), (233, true), (243, true), (244, true), (245, true), (246, true), (255, true), (256, true), (257, true), (266, true), (267, true)],
  [(85, true), (86, true), (97, true), (98, true), (99, true), (109, true), (110, true)],
  [(232, true), (233, true), (234, true), (244, true), (245, true), (246, true), (247, true), (256, true), (257, true), (258, true), (267, true), (268, true)],
  [(86, true), (87, true), (98, true), (99, true), (100, true), (110, true), (111, true)],
  [(233, true), (234, true), (235, true), (245, true), (246, true), (247, true), (248, true), (257, true), (258, true), (259, true), (268, true), (269, true)],
  [(91, true), (92, true), (102, true), (103, true), (104, true), (113, true), (114, true)],
  [(238, true), (239, true), (240, true), (249, true), (250, true), (251, true), (252, true), (260, true), (261, true), (262, true), (270, true), (271, true)],
  [(92, true), (93, true), (103, true), (104, true), (105, true), (114, true), (115, true)],
  [(239, true), (240, true), (241, true), (250, true), (251, true), (252, true), (253, true), (261, true), (262, true), (263, true), (271, true), (272, true)],
  [(93, true), (94, true), (104, true), (105, true), (106, true), (115, true), (116, true)],
  [(240, true), (241, true), (242, true), (251, true), (252, true), (253, true), (254, true), (262, true), (263, true), (264, true), (272, true), (273, true)],
  [(94, true), (95, true), (105, true), (106, true), (107, true), (116, true), (117, true)],
  [(241, true), (242, true), (243, true), (252, true), (253, true), (254, true), (255, true), (263, true), (264, true), (265, true), (273, true), (274, true)],
  [(95, true), (96, true), (106, true), (107, true), (108, true), (117, true), (118, true)],
  [(242, true), (243, true), (244, true), (253, true), (254, true), (255, true), (256, true), (264, true), (265, true), (266, true), (274, true), (275, true)],
  [(96, true), (97, true), (107, true), (108, true), (109, true), (118, true), (119, true)],
  [(243, true), (244, true), (245, true), (254, true), (255, true), (256, true), (257, true), (265, true), (266, true), (267, true), (275, true), (276, true)],
  [(97, true), (98, true), (108, true), (109, true), (110, true), (119, true), (120, true)],
  [(244, true), (245, true), (246, true), (255, true), (256, true), (257, true), (258, true), (266, true), (267, true), (268, true), (276, true), (277, true)],
  [(98, true), (99, true), (109, true), (110, true), (111, true), (120, true), (121, true)],
  [(245, true), (246, true), (247, true), (256, true), (257, true), (258, true), (259, true), (267, true), (268, true), (269, true), (277, true), (278, true)],
  [(103, true), (104, true), (113, true), (114, true), (115, true), (123, true), (124, true)],
  [(250, true), (251, true), (252, true), (260, true), (261, true), (262, true), (263, true), (270, true), (271, true), (272, true), (279, true), (280, true)],
  [(104, true), (105, true), (114, true), (115, true), (116, true), (124, true), (125, true)],
  [(251, true), (252, true), (253, true), (261, true), (262, true), (263, true), (264, true), (271, true), (272, true), (273, true), (280, true), (281, true)],
  [(105, true), (106, true), (115, true), (116, true), (117, true), (125, true), (126, true)],
  [(252, true), (253, true), (254, true), (262, true), (263, true), (264, true), (265, true), (272, true), (273, true), (274, true), (281, true), (282, true)],
  [(106, true), (107, true), (116, true), (117, true), (118, true), (126, true), (127, true)],
  [(253, true), (254, true), (255, true), (263, true), (264, true), (265, true), (266, true), (273, true), (274, true), (275, true), (282, true), (283, true)],
  [(107, true), (108, true), (117, true), (118, true), (119, true), (127, true), (128, true)],
  [(254, true), (255, true), (256, true), (264, true), (265, true), (266, true), (267, true), (274, true), (275, true), (276, true), (283, true), (284, true)],
  [(108, true), (109, true), (118, true), (119, true), (120, true), (128, true), (129, true)],
  [(255, true), (256, true), (257, true), (265, true), (266, true), (267, true), (268, true), (275, true), (276, true), (277, true), (284, true), (285, true)],
  [(109, true), (110, true), (119, true), (120, true), (121, true), (129, true), (130, true)],
  [(256, true), (257, true), (258, true), (266, true), (267, true), (268, true), (269, true), (276, true), (277, true), (278, true), (285, true), (286, true)],
  [(114, true), (115, true), (123, true), (124, true), (125, true), (132, true), (133, true)],
  [(261, true), (262, true), (263, true), (270, true), (271, true), (272, true), (273, true), (279, true), (280, true), (281, true), (287, true), (288, true)],
  [(115, true), (116, true), (124, true), (125, true), (126, true), (133, true), (134, true)],
  [(262, true), (263, true), (264, true), (271, true), (272, true), (273, true), (274, true), (280, true), (281, true), (282, true), (288, true), (289, true)],
  [(116, true), (117, true), (125, true), (126, true), (127, true), (134, true), (135, true)],
  [(263, true), (264, true), (265, true), (272, true), (273, true), (274, true), (275, true), (281, true), (282, true), (283, true), (289, true), (290, true)],
  [(117, true), (118, true), (126, true), (127, true), (128, true), (135, true), (136, true)],
  [(264, true), (265, true), (266, true), (273, true), (274, true), (275, true), (276, true), (282, true), (283, true), (284, true), (290, true), (291, true)],
  [(118, true), (119, true), (127, true), (128, true), (129, true), (136, true), (137, true)],
  [(265, true), (266, true), (267, true), (274, true), (275, true), (276, true), (277, true), (283, true), (284, true), (285, true), (291, true), (292, true)],
  [(119, true), (120, true), (128, true), (129, true), (130, true), (137, true), (138, true)],
  [(266, true), (267, true), (268, true), (275, true), (276, true), (277, true), (278, true), (284, true), (285, true), (286, true), (292, true), (293, true)]
]

def shot23_R5Clause (i : Nat) : (CNF.Clause Nat) :=
  (#[shot23_R5ClauseChunk0, shot23_R5ClauseChunk1, shot23_R5ClauseChunk2, shot23_R5ClauseChunk3, shot23_R5ClauseChunk4, shot23_R5ClauseChunk5, shot23_R5ClauseChunk6, shot23_R5ClauseChunk7, shot23_R5ClauseChunk8, shot23_R5ClauseChunk9, shot23_R5ClauseChunk10, shot23_R5ClauseChunk11, shot23_R5ClauseChunk12, shot23_R5ClauseChunk13, shot23_R5ClauseChunk14, shot23_R5ClauseChunk15, shot23_R5ClauseChunk16, shot23_R5ClauseChunk17, shot23_R5ClauseChunk18, shot23_R5ClauseChunk19, shot23_R5ClauseChunk20, shot23_R5ClauseChunk21, shot23_R5ClauseChunk22, shot23_R5ClauseChunk23, shot23_R5ClauseChunk24, shot23_R5ClauseChunk25, shot23_R5ClauseChunk26, shot23_R5ClauseChunk27, shot23_R5ClauseChunk28, shot23_R5ClauseChunk29, shot23_R5ClauseChunk30, shot23_R5ClauseChunk31, shot23_R5ClauseChunk32, shot23_R5ClauseChunk33, shot23_R5ClauseChunk34, shot23_R5ClauseChunk35, shot23_R5ClauseChunk36, shot23_R5ClauseChunk37, shot23_R5ClauseChunk38, shot23_R5ClauseChunk39, shot23_R5ClauseChunk40, shot23_R5ClauseChunk41, shot23_R5ClauseChunk42, shot23_R5ClauseChunk43, shot23_R5ClauseChunk44, shot23_R5ClauseChunk45, shot23_R5ClauseChunk46, shot23_R5ClauseChunk47, shot23_R5ClauseChunk48, shot23_R5ClauseChunk49, shot23_R5ClauseChunk50, shot23_R5ClauseChunk51, shot23_R5ClauseChunk52, shot23_R5ClauseChunk53, shot23_R5ClauseChunk54][i / 64]!)[i % 64]!

def shot23_R5Cnf : CNF Nat := ⟨Array.ofFn fun i : Fin 3518 => shot23_R5Clause i⟩

private theorem inputSat {a} (h : shot23_R5Cnf.Sat a) (i : Fin 3518) :
    (shot23_R5Clause i).eval a = true := by
  have hi : i.val < shot23_R5Cnf.clauses.size := by simp [shot23_R5Cnf]
  simpa only [shot23_R5Cnf, Array.getElem_ofFn] using (Array.all_eq_true.mp h i hi)

set_option maxHeartbeats 0

private def c3519 : CNF.Clause Nat := [(289, false), (293, false)]
private theorem step3519 {a} (h : shot23_R5Cnf.Sat a) : (c3519).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3329) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 2950) <|
  TrueClauses.cons (inputSat h 2976) <|
  TrueClauses.cons (inputSat h 3125) <|
  TrueClauses.cons (inputSat h 3146) <|
  TrueClauses.cons (inputSat h 3262) <|
  TrueClauses.cons (inputSat h 3513) <|
  TrueClauses.nil

private def c3520 : CNF.Clause Nat := [(265, false), (293, false)]
private theorem step3520 {a} (h : shot23_R5Cnf.Sat a) : (c3520).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3309) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3216) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3054) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 2230) <|
  TrueClauses.cons (inputSat h 2256) <|
  TrueClauses.cons (inputSat h 2492) <|
  TrueClauses.cons (inputSat h 2517) <|
  TrueClauses.cons (inputSat h 2542) <|
  TrueClauses.cons (inputSat h 2749) <|
  TrueClauses.cons (inputSat h 2774) <|
  TrueClauses.cons (inputSat h 2798) <|
  TrueClauses.cons (inputSat h 3505) <|
  TrueClauses.cons (inputSat h 2281) <|
  TrueClauses.cons (inputSat h 2564) <|
  TrueClauses.cons (inputSat h 3471) <|
  TrueClauses.nil

private def c3521 : CNF.Clause Nat := [(119, false), (141, false), (145, false), (127, true)]
private theorem step3521 {a} (h : shot23_R5Cnf.Sat a) : (c3521).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3259) <|
  TrueClauses.cons (inputSat h 3122) <|
  TrueClauses.cons (inputSat h 3280) <|
  TrueClauses.cons (inputSat h 3172) <|
  TrueClauses.cons (inputSat h 2928) <|
  TrueClauses.cons (inputSat h 2953) <|
  TrueClauses.cons (inputSat h 3512) <|
  TrueClauses.nil

private def c3522 : CNF.Clause Nat := [(119, true), (145, false), (127, true)]
private theorem step3522 {a} (h : shot23_R5Cnf.Sat a) : (c3522).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3301) <|
  TrueClauses.cons (inputSat h 3292) <|
  TrueClauses.cons (inputSat h 3280) <|
  TrueClauses.cons (inputSat h 3205) <|
  TrueClauses.cons (inputSat h 3191) <|
  TrueClauses.cons (inputSat h 3172) <|
  TrueClauses.cons (inputSat h 3514) <|
  TrueClauses.cons (inputSat h 3516) <|
  TrueClauses.cons (inputSat h 2955) <|
  TrueClauses.nil

private def c3523 : CNF.Clause Nat := [(126, false), (119, false), (104, true)]
private theorem step3523 {a} (h : shot23_R5Cnf.Sat a) : (c3523).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2953) <|
  TrueClauses.cons (inputSat h 2928) <|
  TrueClauses.cons (inputSat h 2750) <|
  TrueClauses.cons (inputSat h 2725) <|
  TrueClauses.cons (inputSat h 2493) <|
  TrueClauses.cons (inputSat h 2679) <|
  TrueClauses.cons (inputSat h 2704) <|
  TrueClauses.cons (inputSat h 2886) <|
  TrueClauses.cons (inputSat h 2909) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.cons (inputSat h 2394) <|
  TrueClauses.cons (inputSat h 2419) <|
  TrueClauses.cons (inputSat h 3480) <|
  TrueClauses.nil

private def c3524 : CNF.Clause Nat := [(145, false), (293, false)]
private theorem step3524 {a} (h : shot23_R5Cnf.Sat a) : (c3524).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 3107) <|
  TrueClauses.cons (inputSat h 3088) <|
  TrueClauses.cons (inputSat h 2937) <|
  TrueClauses.cons (inputSat h 2912) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2707) <|
  TrueClauses.cons (inputSat h 2681) <|
  TrueClauses.cons (inputSat h 2445) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.cons (inputSat h 104) <|
  TrueClauses.cons (inputSat h 2279) <|
  TrueClauses.cons (inputSat h 1990) <|
  TrueClauses.cons (inputSat h 1964) <|
  TrueClauses.cons (inputSat h 1938) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 1595) <|
  TrueClauses.cons (inputSat h 1620) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 59) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 110) <|
  TrueClauses.cons (inputSat h 127) <|
  TrueClauses.cons (inputSat h 3172) <|
  TrueClauses.cons (inputSat h 3280) <|
  TrueClauses.cons (step3522 h) <|
  TrueClauses.cons (inputSat h 2493) <|
  TrueClauses.cons (inputSat h 2518) <|
  TrueClauses.cons (inputSat h 2543) <|
  TrueClauses.cons (inputSat h 2725) <|
  TrueClauses.cons (inputSat h 2750) <|
  TrueClauses.cons (inputSat h 2775) <|
  TrueClauses.cons (inputSat h 2928) <|
  TrueClauses.cons (inputSat h 2953) <|
  TrueClauses.cons (step3523 h) <|
  TrueClauses.cons (inputSat h 3512) <|
  TrueClauses.cons (inputSat h 2919) <|
  TrueClauses.cons (inputSat h 3498) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 3468) <|
  TrueClauses.cons (inputSat h 1621) <|
  TrueClauses.cons (inputSat h 1920) <|
  TrueClauses.cons (inputSat h 1945) <|
  TrueClauses.cons (inputSat h 2206) <|
  TrueClauses.cons (inputSat h 2208) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 3472) <|
  TrueClauses.cons (inputSat h 1984) <|
  TrueClauses.nil

private def c3525 : CNF.Clause Nat := [(119, false), (128, true), (136, true), (293, false)]
private theorem step3525 {a} (h : shot23_R5Cnf.Sat a) : (c3525).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 3107) <|
  TrueClauses.cons (inputSat h 3088) <|
  TrueClauses.cons (inputSat h 2937) <|
  TrueClauses.cons (inputSat h 2912) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2707) <|
  TrueClauses.cons (inputSat h 2681) <|
  TrueClauses.cons (inputSat h 2445) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.cons (inputSat h 104) <|
  TrueClauses.cons (inputSat h 2279) <|
  TrueClauses.cons (inputSat h 1990) <|
  TrueClauses.cons (inputSat h 1964) <|
  TrueClauses.cons (inputSat h 1938) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 1595) <|
  TrueClauses.cons (inputSat h 1620) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 59) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 110) <|
  TrueClauses.cons (inputSat h 127) <|
  TrueClauses.cons (inputSat h 2493) <|
  TrueClauses.cons (inputSat h 2518) <|
  TrueClauses.cons (inputSat h 2543) <|
  TrueClauses.cons (inputSat h 2725) <|
  TrueClauses.cons (inputSat h 2750) <|
  TrueClauses.cons (inputSat h 2775) <|
  TrueClauses.cons (inputSat h 2928) <|
  TrueClauses.cons (inputSat h 2953) <|
  TrueClauses.cons (step3523 h) <|
  TrueClauses.cons (inputSat h 3512) <|
  TrueClauses.cons (inputSat h 2919) <|
  TrueClauses.cons (inputSat h 3498) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 3468) <|
  TrueClauses.cons (inputSat h 1621) <|
  TrueClauses.cons (inputSat h 1920) <|
  TrueClauses.cons (inputSat h 1945) <|
  TrueClauses.cons (inputSat h 2206) <|
  TrueClauses.cons (inputSat h 2208) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 3472) <|
  TrueClauses.cons (inputSat h 1984) <|
  TrueClauses.nil

private def c3526 : CNF.Clause Nat := [(135, false), (118, true), (128, true), (136, true), (293, false)]
private theorem step3526 {a} (h : shot23_R5Cnf.Sat a) : (c3526).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3525 h) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2279) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 1990) <|
  TrueClauses.cons (inputSat h 1964) <|
  TrueClauses.cons (inputSat h 1938) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 1595) <|
  TrueClauses.cons (inputSat h 1620) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 59) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 110) <|
  TrueClauses.cons (inputSat h 127) <|
  TrueClauses.cons (inputSat h 2944) <|
  TrueClauses.cons (inputSat h 3255) <|
  TrueClauses.cons (inputSat h 3514) <|
  TrueClauses.cons (inputSat h 2760) <|
  TrueClauses.cons (inputSat h 2785) <|
  TrueClauses.cons (inputSat h 3014) <|
  TrueClauses.cons (inputSat h 3500) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2506) <|
  TrueClauses.cons (inputSat h 3488) <|
  TrueClauses.cons (inputSat h 1932) <|
  TrueClauses.cons (inputSat h 1957) <|
  TrueClauses.cons (inputSat h 1982) <|
  TrueClauses.cons (inputSat h 2243) <|
  TrueClauses.cons (inputSat h 2268) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 1611) <|
  TrueClauses.nil

private def c3527 : CNF.Clause Nat := [(70, false), (293, false)]
private theorem step3527 {a} (h : shot23_R5Cnf.Sat a) : (c3527).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 1938) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 1620) <|
  TrueClauses.cons (inputSat h 1595) <|
  TrueClauses.cons (inputSat h 1570) <|
  TrueClauses.cons (inputSat h 2279) <|
  TrueClauses.cons (inputSat h 1990) <|
  TrueClauses.cons (inputSat h 1964) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 1318) <|
  TrueClauses.cons (inputSat h 1303) <|
  TrueClauses.cons (inputSat h 1277) <|
  TrueClauses.cons (inputSat h 1251) <|
  TrueClauses.cons (inputSat h 1024) <|
  TrueClauses.cons (inputSat h 998) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.cons (inputSat h 32) <|
  TrueClauses.cons (inputSat h 59) <|
  TrueClauses.cons (inputSat h 1246) <|
  TrueClauses.cons (inputSat h 1271) <|
  TrueClauses.cons (inputSat h 1296) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1611) <|
  TrueClauses.cons (inputSat h 1885) <|
  TrueClauses.cons (inputSat h 1887) <|
  TrueClauses.cons (inputSat h 3388) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 988) <|
  TrueClauses.nil

private def c3528 : CNF.Clause Nat := [(69, false), (293, false)]
private theorem step3528 {a} (h : shot23_R5Cnf.Sat a) : (c3528).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2445) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 2153) <|
  TrueClauses.cons (inputSat h 2128) <|
  TrueClauses.cons (inputSat h 2102) <|
  TrueClauses.cons (inputSat h 1869) <|
  TrueClauses.cons (inputSat h 1844) <|
  TrueClauses.cons (inputSat h 1818) <|
  TrueClauses.cons (inputSat h 1519) <|
  TrueClauses.cons (inputSat h 1545) <|
  TrueClauses.cons (inputSat h 3107) <|
  TrueClauses.cons (inputSat h 3088) <|
  TrueClauses.cons (inputSat h 2937) <|
  TrueClauses.cons (inputSat h 2912) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 2707) <|
  TrueClauses.cons (inputSat h 2681) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.cons (inputSat h 53) <|
  TrueClauses.cons (inputSat h 1938) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 1620) <|
  TrueClauses.cons (inputSat h 1595) <|
  TrueClauses.cons (inputSat h 1570) <|
  TrueClauses.cons (inputSat h 2279) <|
  TrueClauses.cons (inputSat h 1990) <|
  TrueClauses.cons (inputSat h 1964) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 1318) <|
  TrueClauses.cons (inputSat h 1303) <|
  TrueClauses.cons (inputSat h 1277) <|
  TrueClauses.cons (inputSat h 1251) <|
  TrueClauses.cons (inputSat h 1024) <|
  TrueClauses.cons (inputSat h 998) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.cons (inputSat h 32) <|
  TrueClauses.cons (inputSat h 1219) <|
  TrueClauses.cons (inputSat h 1244) <|
  TrueClauses.cons (inputSat h 1269) <|
  TrueClauses.cons (inputSat h 1509) <|
  TrueClauses.cons (inputSat h 1534) <|
  TrueClauses.cons (inputSat h 1559) <|
  TrueClauses.cons (inputSat h 1806) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 928) <|
  TrueClauses.nil

private def c3529 : CNF.Clause Nat := [(82, false), (293, false)]
private theorem step3529 {a} (h : shot23_R5Cnf.Sat a) : (c3529).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2445) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 2153) <|
  TrueClauses.cons (inputSat h 2128) <|
  TrueClauses.cons (inputSat h 2102) <|
  TrueClauses.cons (inputSat h 1869) <|
  TrueClauses.cons (inputSat h 1844) <|
  TrueClauses.cons (inputSat h 1818) <|
  TrueClauses.cons (inputSat h 1519) <|
  TrueClauses.cons (inputSat h 1545) <|
  TrueClauses.cons (inputSat h 3107) <|
  TrueClauses.cons (inputSat h 3088) <|
  TrueClauses.cons (inputSat h 2937) <|
  TrueClauses.cons (inputSat h 2912) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 2707) <|
  TrueClauses.cons (inputSat h 2681) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.cons (inputSat h 53) <|
  TrueClauses.cons (inputSat h 104) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (inputSat h 1816) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 2100) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 2158) <|
  TrueClauses.cons (inputSat h 2160) <|
  TrueClauses.cons (inputSat h 2168) <|
  TrueClauses.cons (inputSat h 3422) <|
  TrueClauses.cons (inputSat h 3462) <|
  TrueClauses.cons (inputSat h 1795) <|
  TrueClauses.nil

private def c3530 : CNF.Clause Nat := [(95, false), (118, true), (119, true), (128, true), (127, true)]
private theorem step3530 {a} (h : shot23_R5Cnf.Sat a) : (c3530).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2456) <|
  TrueClauses.cons (inputSat h 2458) <|
  TrueClauses.cons (inputSat h 2464) <|
  TrueClauses.cons (inputSat h 3500) <|
  TrueClauses.nil

private def c3531 : CNF.Clause Nat := [(96, true), (95, true), (118, true), (119, true), (293, false)]
private theorem step3531 {a} (h : shot23_R5Cnf.Sat a) : (c3531).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3529 h) <|
  TrueClauses.cons (step3528 h) <|
  TrueClauses.cons (step3527 h) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.nil

private def c3532 : CNF.Clause Nat := [(118, true), (119, true), (128, true), (293, false)]
private theorem step3532 {a} (h : shot23_R5Cnf.Sat a) : (c3532).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 127) <|
  TrueClauses.cons (step3530 h) <|
  TrueClauses.cons (step3531 h) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2483) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (inputSat h 3500) <|
  TrueClauses.nil

private def c3533 : CNF.Clause Nat := [(128, true), (136, true), (293, false)]
private theorem step3533 {a} (h : shot23_R5Cnf.Sat a) : (c3533).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3529 h) <|
  TrueClauses.cons (step3528 h) <|
  TrueClauses.cons (step3527 h) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 110) <|
  TrueClauses.cons (step3525 h) <|
  TrueClauses.cons (step3532 h) <|
  TrueClauses.cons (inputSat h 2466) <|
  TrueClauses.cons (inputSat h 2491) <|
  TrueClauses.cons (inputSat h 2516) <|
  TrueClauses.cons (inputSat h 2748) <|
  TrueClauses.cons (inputSat h 2773) <|
  TrueClauses.cons (inputSat h 2955) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 3488) <|
  TrueClauses.cons (inputSat h 2218) <|
  TrueClauses.nil

private def c3534 : CNF.Clause Nat := [(97, false), (293, false)]
private theorem step3534 {a} (h : shot23_R5Cnf.Sat a) : (c3534).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3529 h) <|
  TrueClauses.cons (step3528 h) <|
  TrueClauses.cons (step3527 h) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 2473) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.nil

private def c3535 : CNF.Clause Nat := [(84, false), (293, false)]
private theorem step3535 {a} (h : shot23_R5Cnf.Sat a) : (c3535).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3534 h) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2279) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 1990) <|
  TrueClauses.cons (inputSat h 1964) <|
  TrueClauses.cons (inputSat h 1938) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 1595) <|
  TrueClauses.cons (inputSat h 1620) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 59) <|
  TrueClauses.cons (inputSat h 110) <|
  TrueClauses.cons (inputSat h 1621) <|
  TrueClauses.cons (inputSat h 1920) <|
  TrueClauses.cons (inputSat h 1945) <|
  TrueClauses.cons (inputSat h 2206) <|
  TrueClauses.cons (inputSat h 2208) <|
  TrueClauses.cons (inputSat h 2218) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 3472) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 1984) <|
  TrueClauses.nil

private def c3536 : CNF.Clause Nat := [(95, false), (293, false)]
private theorem step3536 {a} (h : shot23_R5Cnf.Sat a) : (c3536).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 3107) <|
  TrueClauses.cons (inputSat h 3088) <|
  TrueClauses.cons (inputSat h 2937) <|
  TrueClauses.cons (inputSat h 2912) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2707) <|
  TrueClauses.cons (inputSat h 2681) <|
  TrueClauses.cons (inputSat h 2445) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.cons (inputSat h 104) <|
  TrueClauses.cons (inputSat h 127) <|
  TrueClauses.cons (inputSat h 2394) <|
  TrueClauses.cons (inputSat h 2419) <|
  TrueClauses.cons (inputSat h 2452) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 2456) <|
  TrueClauses.cons (inputSat h 2462) <|
  TrueClauses.cons (inputSat h 2464) <|
  TrueClauses.cons (inputSat h 2466) <|
  TrueClauses.cons (inputSat h 3480) <|
  TrueClauses.cons (inputSat h 3498) <|
  TrueClauses.cons (inputSat h 2886) <|
  TrueClauses.nil

private def c3537 : CNF.Clause Nat := [(293, false)]
private theorem step3537 {a} (h : shot23_R5Cnf.Sat a) : (c3537).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3006) <|
  TrueClauses.cons (inputSat h 3029) <|
  TrueClauses.cons (inputSat h 3045) <|
  TrueClauses.cons (inputSat h 3174) <|
  TrueClauses.cons (inputSat h 3194) <|
  TrueClauses.cons (inputSat h 3208) <|
  TrueClauses.cons (inputSat h 3282) <|
  TrueClauses.cons (inputSat h 3295) <|
  TrueClauses.cons (inputSat h 3304) <|
  TrueClauses.cons (inputSat h 3333) <|
  TrueClauses.cons (inputSat h 3335) <|
  TrueClauses.cons (step3520 h) <|
  TrueClauses.cons (inputSat h 3515) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 110) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 2254) <|
  TrueClauses.cons (inputSat h 2538) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (step3527 h) <|
  TrueClauses.cons (step3528 h) <|
  TrueClauses.cons (step3529 h) <|
  TrueClauses.cons (step3534 h) <|
  TrueClauses.cons (step3535 h) <|
  TrueClauses.cons (step3536 h) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2475) <|
  TrueClauses.cons (inputSat h 2483) <|
  TrueClauses.cons (inputSat h 2485) <|
  TrueClauses.cons (inputSat h 2491) <|
  TrueClauses.cons (inputSat h 2493) <|
  TrueClauses.cons (step3532 h) <|
  TrueClauses.cons (inputSat h 3488) <|
  TrueClauses.cons (inputSat h 3012) <|
  TrueClauses.nil

private def c3538 : CNF.Clause Nat := [(274, false), (257, true), (275, true), (243, true)]
private theorem step3538 {a} (h : shot23_R5Cnf.Sat a) : (c3538).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2523) <|
  TrueClauses.cons (inputSat h 2732) <|
  TrueClauses.cons (inputSat h 2757) <|
  TrueClauses.cons (inputSat h 2782) <|
  TrueClauses.cons (inputSat h 2962) <|
  TrueClauses.cons (inputSat h 2987) <|
  TrueClauses.cons (inputSat h 3011) <|
  TrueClauses.cons (inputSat h 3132) <|
  TrueClauses.cons (inputSat h 3133) <|
  TrueClauses.cons (inputSat h 3142) <|
  TrueClauses.cons (inputSat h 3143) <|
  TrueClauses.cons (inputSat h 3487) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 2548) <|
  TrueClauses.nil

private def c3539 : CNF.Clause Nat := [(268, false), (265, true), (266, true), (276, true), (257, true), (275, true), (243, true)]
private theorem step3539 {a} (h : shot23_R5Cnf.Sat a) : (c3539).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2259) <|
  TrueClauses.cons (inputSat h 2285) <|
  TrueClauses.cons (inputSat h 2522) <|
  TrueClauses.cons (inputSat h 2548) <|
  TrueClauses.cons (inputSat h 2571) <|
  TrueClauses.cons (inputSat h 2754) <|
  TrueClauses.cons (inputSat h 2780) <|
  TrueClauses.cons (inputSat h 3008) <|
  TrueClauses.cons (inputSat h 3471) <|
  TrueClauses.cons (inputSat h 3487) <|
  TrueClauses.cons (inputSat h 2223) <|
  TrueClauses.nil

private def c3540 : CNF.Clause Nat := [(255, false), (228, true), (263, true), (243, true)]
private theorem step3540 {a} (h : shot23_R5Cnf.Sat a) : (c3540).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1884) <|
  TrueClauses.cons (inputSat h 1910) <|
  TrueClauses.cons (inputSat h 2174) <|
  TrueClauses.cons (inputSat h 2200) <|
  TrueClauses.cons (inputSat h 2225) <|
  TrueClauses.cons (inputSat h 2433) <|
  TrueClauses.cons (inputSat h 2459) <|
  TrueClauses.cons (inputSat h 2663) <|
  TrueClauses.cons (inputSat h 2689) <|
  TrueClauses.cons (inputSat h 2714) <|
  TrueClauses.cons (inputSat h 2747) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.cons (inputSat h 1848) <|
  TrueClauses.nil

private def c3541 : CNF.Clause Nat := [(277, false), (254, true), (256, true), (267, true), (265, true), (266, true), (276, true), (255, true), (257, true), (275, true), (243, true)]
private theorem step3541 {a} (h : shot23_R5Cnf.Sat a) : (c3541).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2526) <|
  TrueClauses.cons (inputSat h 2552) <|
  TrueClauses.cons (inputSat h 3487) <|
  TrueClauses.nil

private def c3542 : CNF.Clause Nat := [(264, false), (279, true), (250, true), (263, true)]
private theorem step3542 {a} (h : shot23_R5Cnf.Sat a) : (c3542).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2414) <|
  TrueClauses.cons (inputSat h 2440) <|
  TrueClauses.cons (inputSat h 2648) <|
  TrueClauses.cons (inputSat h 2672) <|
  TrueClauses.cons (inputSat h 2697) <|
  TrueClauses.cons (inputSat h 2860) <|
  TrueClauses.cons (inputSat h 2878) <|
  TrueClauses.cons (inputSat h 2931) <|
  TrueClauses.cons (inputSat h 2933) <|
  TrueClauses.cons (inputSat h 2941) <|
  TrueClauses.cons (inputSat h 3479) <|
  TrueClauses.cons (inputSat h 2383) <|
  TrueClauses.cons (inputSat h 2389) <|
  TrueClauses.cons (inputSat h 3493) <|
  TrueClauses.nil

private def c3543 : CNF.Clause Nat := [(254, true), (256, true), (267, true), (265, true), (266, true), (276, true), (284, true), (264, true), (255, true), (257, true), (275, true), (243, true)]
private theorem step3543 {a} (h : shot23_R5Cnf.Sat a) : (c3543).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3539 h) <|
  TrueClauses.cons (step3538 h) <|
  TrueClauses.cons (step3541 h) <|
  TrueClauses.cons (inputSat h 3501) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.cons (inputSat h 3271) <|
  TrueClauses.nil

private def c3544 : CNF.Clause Nat := [(256, true), (267, true), (265, true), (266, true), (276, true), (284, true), (264, true), (255, true), (203, true), (219, true), (257, true), (275, true), (243, true)]
private theorem step3544 {a} (h : shot23_R5Cnf.Sat a) : (c3544).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3543 h) <|
  TrueClauses.cons (inputSat h 1883) <|
  TrueClauses.cons (inputSat h 1909) <|
  TrueClauses.cons (inputSat h 1935) <|
  TrueClauses.cons (inputSat h 2198) <|
  TrueClauses.cons (inputSat h 2223) <|
  TrueClauses.cons (inputSat h 2248) <|
  TrueClauses.cons (inputSat h 2507) <|
  TrueClauses.cons (inputSat h 2532) <|
  TrueClauses.cons (inputSat h 3451) <|
  TrueClauses.cons (inputSat h 1600) <|
  TrueClauses.cons (inputSat h 1626) <|
  TrueClauses.cons (inputSat h 3429) <|
  TrueClauses.nil

private def c3545 : CNF.Clause Nat := [(256, false), (268, true), (235, true), (219, true), (257, true)]
private theorem step3545 {a} (h : shot23_R5Cnf.Sat a) : (c3545).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1989) <|
  TrueClauses.cons (inputSat h 2252) <|
  TrueClauses.cons (inputSat h 2277) <|
  TrueClauses.cons (inputSat h 2300) <|
  TrueClauses.cons (inputSat h 2536) <|
  TrueClauses.cons (inputSat h 2560) <|
  TrueClauses.cons (inputSat h 2579) <|
  TrueClauses.cons (inputSat h 2770) <|
  TrueClauses.cons (inputSat h 2771) <|
  TrueClauses.cons (inputSat h 2781) <|
  TrueClauses.cons (inputSat h 3455) <|
  TrueClauses.cons (inputSat h 3475) <|
  TrueClauses.cons (inputSat h 2012) <|
  TrueClauses.nil

private def c3546 : CNF.Clause Nat := [(265, true), (266, true), (276, true), (284, true), (264, true), (255, true), (235, true), (203, true), (219, true), (257, true), (275, true), (243, true)]
private theorem step3546 {a} (h : shot23_R5Cnf.Sat a) : (c3546).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3539 h) <|
  TrueClauses.cons (step3545 h) <|
  TrueClauses.cons (step3544 h) <|
  TrueClauses.cons (inputSat h 2258) <|
  TrueClauses.cons (inputSat h 2284) <|
  TrueClauses.cons (inputSat h 2307) <|
  TrueClauses.cons (inputSat h 2546) <|
  TrueClauses.cons (inputSat h 2569) <|
  TrueClauses.cons (inputSat h 2586) <|
  TrueClauses.cons (inputSat h 2821) <|
  TrueClauses.cons (inputSat h 2833) <|
  TrueClauses.cons (inputSat h 3010) <|
  TrueClauses.cons (inputSat h 3475) <|
  TrueClauses.cons (inputSat h 1988) <|
  TrueClauses.cons (inputSat h 2012) <|
  TrueClauses.cons (inputSat h 3455) <|
  TrueClauses.nil

private def c3547 : CNF.Clause Nat := [(265, false), (264, true), (188, true), (203, true), (228, true), (263, true), (243, true)]
private theorem step3547 {a} (h : shot23_R5Cnf.Sat a) : (c3547).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2178) <|
  TrueClauses.cons (inputSat h 2204) <|
  TrueClauses.cons (inputSat h 2441) <|
  TrueClauses.cons (inputSat h 2467) <|
  TrueClauses.cons (inputSat h 2673) <|
  TrueClauses.cons (inputSat h 2699) <|
  TrueClauses.cons (inputSat h 2724) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.cons (inputSat h 1495) <|
  TrueClauses.cons (inputSat h 1521) <|
  TrueClauses.cons (inputSat h 1547) <|
  TrueClauses.cons (inputSat h 1823) <|
  TrueClauses.cons (inputSat h 1848) <|
  TrueClauses.cons (inputSat h 1873) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.cons (inputSat h 1221) <|
  TrueClauses.cons (inputSat h 1247) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.nil

private def c3548 : CNF.Clause Nat := [(217, false), (266, false), (265, true), (264, true), (255, true), (243, true)]
private theorem step3548 {a} (h : shot23_R5Cnf.Sat a) : (c3548).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2726) <|
  TrueClauses.cons (inputSat h 2700) <|
  TrueClauses.cons (inputSat h 2519) <|
  TrueClauses.cons (inputSat h 2468) <|
  TrueClauses.cons (inputSat h 2231) <|
  TrueClauses.cons (inputSat h 2205) <|
  TrueClauses.cons (inputSat h 1892) <|
  TrueClauses.cons (inputSat h 1900) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.nil

private def c3549 : CNF.Clause Nat := [(266, false), (265, true), (264, true), (255, true), (195, true), (181, true), (219, true), (243, true)]
private theorem step3549 {a} (h : shot23_R5Cnf.Sat a) : (c3549).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2205) <|
  TrueClauses.cons (inputSat h 2231) <|
  TrueClauses.cons (inputSat h 2257) <|
  TrueClauses.cons (inputSat h 2283) <|
  TrueClauses.cons (inputSat h 2519) <|
  TrueClauses.cons (inputSat h 2544) <|
  TrueClauses.cons (inputSat h 2776) <|
  TrueClauses.cons (step3548 h) <|
  TrueClauses.cons (inputSat h 3451) <|
  TrueClauses.cons (inputSat h 1052) <|
  TrueClauses.cons (inputSat h 1299) <|
  TrueClauses.cons (inputSat h 1324) <|
  TrueClauses.cons (inputSat h 1348) <|
  TrueClauses.cons (inputSat h 1614) <|
  TrueClauses.cons (inputSat h 1639) <|
  TrueClauses.cons (inputSat h 1663) <|
  TrueClauses.cons (inputSat h 1915) <|
  TrueClauses.cons (inputSat h 1916) <|
  TrueClauses.cons (inputSat h 1926) <|
  TrueClauses.cons (inputSat h 3393) <|
  TrueClauses.cons (inputSat h 3413) <|
  TrueClauses.cons (inputSat h 1073) <|
  TrueClauses.nil

private def c3550 : CNF.Clause Nat := [(276, false), (266, true), (265, true), (264, true), (255, true), (274, true), (181, true), (203, true), (263, true), (275, true), (243, true)]
private theorem step3550 {a} (h : shot23_R5Cnf.Sat a) : (c3550).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2525) <|
  TrueClauses.cons (inputSat h 2551) <|
  TrueClauses.cons (inputSat h 2735) <|
  TrueClauses.cons (inputSat h 2786) <|
  TrueClauses.cons (inputSat h 3110) <|
  TrueClauses.cons (inputSat h 3179) <|
  TrueClauses.cons (inputSat h 3181) <|
  TrueClauses.cons (inputSat h 3499) <|
  TrueClauses.cons (inputSat h 1856) <|
  TrueClauses.cons (inputSat h 1882) <|
  TrueClauses.cons (inputSat h 1908) <|
  TrueClauses.cons (inputSat h 2171) <|
  TrueClauses.cons (inputSat h 2196) <|
  TrueClauses.cons (inputSat h 2221) <|
  TrueClauses.cons (inputSat h 2455) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 1279) <|
  TrueClauses.cons (inputSat h 1305) <|
  TrueClauses.cons (inputSat h 1331) <|
  TrueClauses.cons (inputSat h 1599) <|
  TrueClauses.cons (inputSat h 1624) <|
  TrueClauses.cons (inputSat h 1923) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 966) <|
  TrueClauses.cons (inputSat h 991) <|
  TrueClauses.cons (inputSat h 1235) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.nil

private def c3551 : CNF.Clause Nat := [(127, true), (96, false)]
private theorem step3551 {a} (h : shot23_R5Cnf.Sat a) : (c3551).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2493) <|
  TrueClauses.cons (inputSat h 2491) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (inputSat h 2485) <|
  TrueClauses.cons (inputSat h 2483) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2475) <|
  TrueClauses.cons (inputSat h 2473) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2239) <|
  TrueClauses.cons (inputSat h 2214) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 1928) <|
  TrueClauses.cons (inputSat h 1903) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 96) <|
  TrueClauses.cons (inputSat h 3500) <|
  TrueClauses.cons (inputSat h 128) <|
  TrueClauses.cons (inputSat h 3012) <|
  TrueClauses.cons (inputSat h 3108) <|
  TrueClauses.cons (inputSat h 3488) <|
  TrueClauses.cons (inputSat h 3498) <|
  TrueClauses.cons (inputSat h 110) <|
  TrueClauses.cons (inputSat h 2278) <|
  TrueClauses.cons (inputSat h 2301) <|
  TrueClauses.cons (inputSat h 2561) <|
  TrueClauses.cons (inputSat h 2580) <|
  TrueClauses.cons (inputSat h 116) <|
  TrueClauses.cons (inputSat h 2412) <|
  TrueClauses.cons (inputSat h 2646) <|
  TrueClauses.cons (inputSat h 2669) <|
  TrueClauses.cons (inputSat h 2858) <|
  TrueClauses.cons (inputSat h 2875) <|
  TrueClauses.cons (inputSat h 2905) <|
  TrueClauses.cons (inputSat h 2907) <|
  TrueClauses.cons (inputSat h 2915) <|
  TrueClauses.cons (inputSat h 3452) <|
  TrueClauses.cons (inputSat h 3464) <|
  TrueClauses.cons (inputSat h 72) <|
  TrueClauses.cons (inputSat h 1300) <|
  TrueClauses.cons (inputSat h 1325) <|
  TrueClauses.cons (inputSat h 1349) <|
  TrueClauses.cons (inputSat h 1590) <|
  TrueClauses.cons (inputSat h 1615) <|
  TrueClauses.cons (inputSat h 1640) <|
  TrueClauses.cons (inputSat h 1664) <|
  TrueClauses.cons (inputSat h 1939) <|
  TrueClauses.cons (inputSat h 1941) <|
  TrueClauses.cons (inputSat h 81) <|
  TrueClauses.cons (inputSat h 1490) <|
  TrueClauses.cons (inputSat h 1515) <|
  TrueClauses.cons (inputSat h 1540) <|
  TrueClauses.cons (inputSat h 1814) <|
  TrueClauses.cons (inputSat h 1839) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 3456) <|
  TrueClauses.cons (inputSat h 3478) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (inputSat h 992) <|
  TrueClauses.cons (inputSat h 1211) <|
  TrueClauses.cons (inputSat h 1261) <|
  TrueClauses.cons (inputSat h 88) <|
  TrueClauses.cons (inputSat h 1699) <|
  TrueClauses.cons (inputSat h 103) <|
  TrueClauses.cons (inputSat h 2628) <|
  TrueClauses.cons (inputSat h 3390) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 3414) <|
  TrueClauses.cons (inputSat h 3506) <|
  TrueClauses.cons (inputSat h 34) <|
  TrueClauses.cons (inputSat h 41) <|
  TrueClauses.cons (inputSat h 48) <|
  TrueClauses.cons (inputSat h 132) <|
  TrueClauses.cons (step3538 h) <|
  TrueClauses.cons (step3540 h) <|
  TrueClauses.cons (step3542 h) <|
  TrueClauses.cons (step3547 h) <|
  TrueClauses.cons (step3549 h) <|
  TrueClauses.cons (step3550 h) <|
  TrueClauses.cons (step3546 h) <|
  TrueClauses.cons (inputSat h 2739) <|
  TrueClauses.cons (inputSat h 3120) <|
  TrueClauses.cons (inputSat h 3243) <|
  TrueClauses.cons (inputSat h 3256) <|
  TrueClauses.cons (inputSat h 3269) <|
  TrueClauses.cons (inputSat h 3287) <|
  TrueClauses.cons (inputSat h 3289) <|
  TrueClauses.cons (inputSat h 3499) <|
  TrueClauses.cons (inputSat h 3511) <|
  TrueClauses.cons (inputSat h 2703) <|
  TrueClauses.nil

private def c3552 : CNF.Clause Nat := [(263, true), (284, false), (255, true), (265, true), (266, true), (275, true), (274, true)]
private theorem step3552 {a} (h : shot23_R5Cnf.Sat a) : (c3552).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3289) <|
  TrueClauses.cons (inputSat h 3287) <|
  TrueClauses.cons (inputSat h 3269) <|
  TrueClauses.cons (inputSat h 3256) <|
  TrueClauses.cons (inputSat h 3243) <|
  TrueClauses.cons (inputSat h 3120) <|
  TrueClauses.cons (inputSat h 2948) <|
  TrueClauses.cons (inputSat h 2739) <|
  TrueClauses.cons (inputSat h 3499) <|
  TrueClauses.cons (inputSat h 3511) <|
  TrueClauses.cons (inputSat h 2703) <|
  TrueClauses.nil

private def c3553 : CNF.Clause Nat := [(263, false), (96, false)]
private theorem step3553 {a} (h : shot23_R5Cnf.Sat a) : (c3553).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 79) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (inputSat h 2124) <|
  TrueClauses.cons (inputSat h 2150) <|
  TrueClauses.cons (inputSat h 2176) <|
  TrueClauses.cons (inputSat h 2388) <|
  TrueClauses.cons (inputSat h 2413) <|
  TrueClauses.cons (inputSat h 2438) <|
  TrueClauses.cons (inputSat h 2627) <|
  TrueClauses.cons (inputSat h 2647) <|
  TrueClauses.cons (inputSat h 2859) <|
  TrueClauses.cons (inputSat h 2876) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 1794) <|
  TrueClauses.cons (inputSat h 1819) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.nil

private def c3554 : CNF.Clause Nat := [(238, false), (239, true), (251, true), (214, true), (240, true), (241, true), (229, true), (228, true), (96, false)]
private theorem step3554 {a} (h : shot23_R5Cnf.Sat a) : (c3554).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 79) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (inputSat h 1794) <|
  TrueClauses.cons (inputSat h 2105) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.nil

private def c3555 : CNF.Clause Nat := [(239, true), (261, true), (262, true), (251, true), (214, true), (240, true), (241, true), (229, true), (228, true), (250, true), (96, false)]
private theorem step3555 {a} (h : shot23_R5Cnf.Sat a) : (c3555).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 1762) <|
  TrueClauses.cons (inputSat h 1743) <|
  TrueClauses.cons (inputSat h 1461) <|
  TrueClauses.cons (inputSat h 1437) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1192) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 1099) <|
  TrueClauses.cons (inputSat h 1119) <|
  TrueClauses.cons (inputSat h 3396) <|
  TrueClauses.cons (inputSat h 50) <|
  TrueClauses.cons (inputSat h 40) <|
  TrueClauses.cons (inputSat h 79) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (step3554 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 1144) <|
  TrueClauses.cons (inputSat h 1439) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1489) <|
  TrueClauses.cons (inputSat h 1745) <|
  TrueClauses.cons (inputSat h 1765) <|
  TrueClauses.cons (inputSat h 1788) <|
  TrueClauses.cons (inputSat h 2045) <|
  TrueClauses.cons (inputSat h 2058) <|
  TrueClauses.cons (inputSat h 2103) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.cons (inputSat h 1110) <|
  TrueClauses.nil

private def c3556 : CNF.Clause Nat := [(239, false), (96, false)]
private theorem step3556 {a} (h : shot23_R5Cnf.Sat a) : (c3556).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 1762) <|
  TrueClauses.cons (inputSat h 1743) <|
  TrueClauses.cons (inputSat h 1461) <|
  TrueClauses.cons (inputSat h 1437) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1192) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 1099) <|
  TrueClauses.cons (inputSat h 1119) <|
  TrueClauses.cons (inputSat h 3396) <|
  TrueClauses.cons (inputSat h 50) <|
  TrueClauses.cons (inputSat h 40) <|
  TrueClauses.cons (inputSat h 79) <|
  TrueClauses.cons (inputSat h 1442) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1494) <|
  TrueClauses.cons (inputSat h 1750) <|
  TrueClauses.cons (inputSat h 1772) <|
  TrueClauses.cons (inputSat h 1796) <|
  TrueClauses.cons (inputSat h 2050) <|
  TrueClauses.cons (inputSat h 2065) <|
  TrueClauses.cons (inputSat h 2338) <|
  TrueClauses.cons (inputSat h 2350) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.cons (inputSat h 1110) <|
  TrueClauses.cons (inputSat h 1133) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.nil

private def c3557 : CNF.Clause Nat := [(227, false), (251, true), (214, true), (240, true), (241, true), (229, true), (228, true), (96, false)]
private theorem step3557 {a} (h : shot23_R5Cnf.Sat a) : (c3557).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3556 h) <|
  TrueClauses.cons (inputSat h 2115) <|
  TrueClauses.cons (inputSat h 2122) <|
  TrueClauses.cons (inputSat h 2123) <|
  TrueClauses.cons (step3555 h) <|
  TrueClauses.nil

private def c3558 : CNF.Clause Nat := [(213, false), (214, true), (96, false)]
private theorem step3558 {a} (h : shot23_R5Cnf.Sat a) : (c3558).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 2214) <|
  TrueClauses.cons (inputSat h 1903) <|
  TrueClauses.cons (inputSat h 1928) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 1532) <|
  TrueClauses.cons (inputSat h 1242) <|
  TrueClauses.cons (inputSat h 1217) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 463) <|
  TrueClauses.cons (inputSat h 438) <|
  TrueClauses.cons (inputSat h 679) <|
  TrueClauses.cons (inputSat h 654) <|
  TrueClauses.cons (inputSat h 413) <|
  TrueClauses.cons (inputSat h 895) <|
  TrueClauses.cons (inputSat h 870) <|
  TrueClauses.cons (inputSat h 629) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1192) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 1461) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 608) <|
  TrueClauses.cons (inputSat h 3350) <|
  TrueClauses.cons (inputSat h 202) <|
  TrueClauses.cons (inputSat h 3340) <|
  TrueClauses.cons (inputSat h 3) <|
  TrueClauses.cons (inputSat h 9) <|
  TrueClauses.cons (inputSat h 40) <|
  TrueClauses.cons (inputSat h 31) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 892) <|
  TrueClauses.cons (inputSat h 918) <|
  TrueClauses.cons (inputSat h 1189) <|
  TrueClauses.cons (inputSat h 1214) <|
  TrueClauses.cons (inputSat h 1479) <|
  TrueClauses.cons (inputSat h 1504) <|
  TrueClauses.cons (inputSat h 1529) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (inputSat h 419) <|
  TrueClauses.cons (inputSat h 445) <|
  TrueClauses.cons (inputSat h 471) <|
  TrueClauses.cons (inputSat h 639) <|
  TrueClauses.cons (inputSat h 665) <|
  TrueClauses.cons (inputSat h 690) <|
  TrueClauses.cons (inputSat h 3351) <|
  TrueClauses.cons (inputSat h 186) <|
  TrueClauses.cons (inputSat h 211) <|
  TrueClauses.cons (inputSat h 3339) <|
  TrueClauses.nil

private def c3559 : CNF.Clause Nat := [(251, true), (214, true), (240, true), (241, true), (229, true), (228, true), (96, false)]
private theorem step3559 {a} (h : shot23_R5Cnf.Sat a) : (c3559).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3558 h) <|
  TrueClauses.cons (step3556 h) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 79) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (step3557 h) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.nil

private def c3560 : CNF.Clause Nat := [(251, false), (240, true), (241, true), (229, true), (228, true), (96, false)]
private theorem step3560 {a} (h : shot23_R5Cnf.Sat a) : (c3560).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 96) <|
  TrueClauses.cons (step3553 h) <|
  TrueClauses.cons (step3540 h) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (inputSat h 127) <|
  TrueClauses.cons (inputSat h 2451) <|
  TrueClauses.cons (inputSat h 2638) <|
  TrueClauses.cons (inputSat h 2639) <|
  TrueClauses.cons (inputSat h 2648) <|
  TrueClauses.cons (inputSat h 2655) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.cons (inputSat h 3483) <|
  TrueClauses.cons (inputSat h 2204) <|
  TrueClauses.nil

private def c3561 : CNF.Clause Nat := [(214, false), (229, true), (96, false)]
private theorem step3561 {a} (h : shot23_R5Cnf.Sat a) : (c3561).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2214) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 1903) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 1928) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 96) <|
  TrueClauses.cons (inputSat h 1216) <|
  TrueClauses.cons (inputSat h 1241) <|
  TrueClauses.cons (inputSat h 1506) <|
  TrueClauses.cons (inputSat h 1531) <|
  TrueClauses.cons (inputSat h 1556) <|
  TrueClauses.cons (inputSat h 1807) <|
  TrueClauses.cons (inputSat h 1808) <|
  TrueClauses.cons (inputSat h 1818) <|
  TrueClauses.cons (inputSat h 1826) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.cons (inputSat h 1274) <|
  TrueClauses.cons (inputSat h 1278) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.nil

private def c3562 : CNF.Clause Nat := [(240, true), (241, true), (229, true), (228, true), (96, false)]
private theorem step3562 {a} (h : shot23_R5Cnf.Sat a) : (c3562).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3561 h) <|
  TrueClauses.cons (step3560 h) <|
  TrueClauses.cons (step3559 h) <|
  TrueClauses.nil

private def c3563 : CNF.Clause Nat := [(240, false), (96, false)]
private theorem step3563 {a} (h : shot23_R5Cnf.Sat a) : (c3563).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3553 h) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2675) <|
  TrueClauses.cons (inputSat h 2618) <|
  TrueClauses.cons (inputSat h 2667) <|
  TrueClauses.cons (inputSat h 2665) <|
  TrueClauses.cons (inputSat h 2635) <|
  TrueClauses.cons (inputSat h 3135) <|
  TrueClauses.cons (inputSat h 3106) <|
  TrueClauses.cons (inputSat h 3087) <|
  TrueClauses.cons (inputSat h 3508) <|
  TrueClauses.cons (inputSat h 3062) <|
  TrueClauses.cons (inputSat h 3492) <|
  TrueClauses.cons (inputSat h 113) <|
  TrueClauses.cons (inputSat h 133) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (inputSat h 2399) <|
  TrueClauses.cons (inputSat h 2401) <|
  TrueClauses.cons (inputSat h 2405) <|
  TrueClauses.cons (inputSat h 2409) <|
  TrueClauses.cons (inputSat h 2411) <|
  TrueClauses.cons (inputSat h 2414) <|
  TrueClauses.cons (inputSat h 2415) <|
  TrueClauses.cons (inputSat h 2416) <|
  TrueClauses.cons (inputSat h 2417) <|
  TrueClauses.cons (inputSat h 2418) <|
  TrueClauses.cons (inputSat h 3493) <|
  TrueClauses.cons (inputSat h 3495) <|
  TrueClauses.cons (inputSat h 3220) <|
  TrueClauses.nil

private def c3564 : CNF.Clause Nat := [(241, false), (96, false)]
private theorem step3564 {a} (h : shot23_R5Cnf.Sat a) : (c3564).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3553 h) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2675) <|
  TrueClauses.cons (inputSat h 2618) <|
  TrueClauses.cons (inputSat h 2667) <|
  TrueClauses.cons (inputSat h 2665) <|
  TrueClauses.cons (inputSat h 2635) <|
  TrueClauses.cons (inputSat h 3135) <|
  TrueClauses.cons (inputSat h 3106) <|
  TrueClauses.cons (inputSat h 3087) <|
  TrueClauses.cons (inputSat h 3508) <|
  TrueClauses.cons (inputSat h 3062) <|
  TrueClauses.cons (inputSat h 3492) <|
  TrueClauses.cons (inputSat h 113) <|
  TrueClauses.cons (inputSat h 133) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 2426) <|
  TrueClauses.cons (inputSat h 2430) <|
  TrueClauses.cons (inputSat h 2434) <|
  TrueClauses.cons (inputSat h 2436) <|
  TrueClauses.cons (inputSat h 2440) <|
  TrueClauses.cons (inputSat h 2442) <|
  TrueClauses.cons (inputSat h 2443) <|
  TrueClauses.cons (inputSat h 2444) <|
  TrueClauses.cons (inputSat h 3495) <|
  TrueClauses.cons (inputSat h 3064) <|
  TrueClauses.cons (inputSat h 3220) <|
  TrueClauses.cons (inputSat h 3493) <|
  TrueClauses.nil

private def c3565 : CNF.Clause Nat := [(228, true), (96, false)]
private theorem step3565 {a} (h : shot23_R5Cnf.Sat a) : (c3565).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3564 h) <|
  TrueClauses.cons (step3563 h) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1192) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 1461) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 40) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 2214) <|
  TrueClauses.cons (inputSat h 1903) <|
  TrueClauses.cons (inputSat h 1928) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 1532) <|
  TrueClauses.cons (inputSat h 1242) <|
  TrueClauses.cons (inputSat h 1217) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 31) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (step3562 h) <|
  TrueClauses.cons (inputSat h 1198) <|
  TrueClauses.cons (inputSat h 1224) <|
  TrueClauses.cons (inputSat h 1250) <|
  TrueClauses.cons (inputSat h 1492) <|
  TrueClauses.cons (inputSat h 1518) <|
  TrueClauses.cons (inputSat h 1543) <|
  TrueClauses.cons (inputSat h 1791) <|
  TrueClauses.cons (inputSat h 1817) <|
  TrueClauses.cons (inputSat h 2101) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.cons (inputSat h 885) <|
  TrueClauses.cons (inputSat h 910) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.nil

private def c3566 : CNF.Clause Nat := [(96, false)]
private theorem step3566 {a} (h : shot23_R5Cnf.Sat a) : (c3566).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 96) <|
  TrueClauses.cons (inputSat h 1878) <|
  TrueClauses.cons (inputSat h 1903) <|
  TrueClauses.cons (inputSat h 1928) <|
  TrueClauses.cons (inputSat h 2164) <|
  TrueClauses.cons (inputSat h 2189) <|
  TrueClauses.cons (inputSat h 2214) <|
  TrueClauses.cons (inputSat h 2421) <|
  TrueClauses.cons (inputSat h 2446) <|
  TrueClauses.cons (inputSat h 2479) <|
  TrueClauses.cons (inputSat h 2481) <|
  TrueClauses.cons (inputSat h 2489) <|
  TrueClauses.cons (step3551 h) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (step3565 h) <|
  TrueClauses.cons (inputSat h 1223) <|
  TrueClauses.cons (inputSat h 1249) <|
  TrueClauses.cons (inputSat h 1516) <|
  TrueClauses.cons (inputSat h 1541) <|
  TrueClauses.cons (inputSat h 1566) <|
  TrueClauses.cons (inputSat h 1865) <|
  TrueClauses.cons (inputSat h 1890) <|
  TrueClauses.cons (inputSat h 2126) <|
  TrueClauses.cons (inputSat h 2128) <|
  TrueClauses.cons (inputSat h 2129) <|
  TrueClauses.cons (inputSat h 2138) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 1274) <|
  TrueClauses.nil

private def c3567 : CNF.Clause Nat := [(176, false), (228, false)]
private theorem step3567 {a} (h : shot23_R5Cnf.Sat a) : (c3567).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2099) <|
  TrueClauses.cons (inputSat h 2077) <|
  TrueClauses.cons (inputSat h 1815) <|
  TrueClauses.cons (inputSat h 1790) <|
  TrueClauses.cons (inputSat h 1766) <|
  TrueClauses.cons (inputSat h 1516) <|
  TrueClauses.cons (inputSat h 1491) <|
  TrueClauses.cons (inputSat h 1465) <|
  TrueClauses.cons (inputSat h 1197) <|
  TrueClauses.cons (inputSat h 1171) <|
  TrueClauses.cons (inputSat h 875) <|
  TrueClauses.cons (inputSat h 883) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.nil

private def c3568 : CNF.Clause Nat := [(127, false), (125, true), (108, true), (102, true), (81, true)]
private theorem step3568 {a} (h : shot23_R5Cnf.Sat a) : (c3568).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 2706) <|
  TrueClauses.cons (inputSat h 2731) <|
  TrueClauses.cons (inputSat h 2911) <|
  TrueClauses.cons (inputSat h 2936) <|
  TrueClauses.cons (inputSat h 2961) <|
  TrueClauses.cons (inputSat h 3106) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.cons (inputSat h 2394) <|
  TrueClauses.cons (inputSat h 2419) <|
  TrueClauses.cons (inputSat h 2452) <|
  TrueClauses.cons (inputSat h 3496) <|
  TrueClauses.cons (inputSat h 2386) <|
  TrueClauses.cons (inputSat h 2625) <|
  TrueClauses.cons (inputSat h 2644) <|
  TrueClauses.cons (inputSat h 2844) <|
  TrueClauses.cons (inputSat h 2856) <|
  TrueClauses.cons (inputSat h 3462) <|
  TrueClauses.cons (inputSat h 3476) <|
  TrueClauses.cons (inputSat h 2104) <|
  TrueClauses.nil

private def c3569 : CNF.Clause Nat := [(67, false), (51, true), (30, true)]
private theorem step3569 {a} (h : shot23_R5Cnf.Sat a) : (c3569).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1165) <|
  TrueClauses.cons (inputSat h 1190) <|
  TrueClauses.cons (inputSat h 1215) <|
  TrueClauses.cons (inputSat h 1455) <|
  TrueClauses.cons (inputSat h 1480) <|
  TrueClauses.cons (inputSat h 1505) <|
  TrueClauses.cons (inputSat h 1755) <|
  TrueClauses.cons (inputSat h 1777) <|
  TrueClauses.cons (inputSat h 3398) <|
  TrueClauses.cons (inputSat h 3382) <|
  TrueClauses.cons (inputSat h 874) <|
  TrueClauses.nil

private def c3570 : CNF.Clause Nat := [(68, false), (41, true), (57, true), (30, true)]
private theorem step3570 {a} (h : shot23_R5Cnf.Sat a) : (c3570).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1217) <|
  TrueClauses.cons (inputSat h 1242) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1532) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 3406) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.cons (inputSat h 934) <|
  TrueClauses.nil

private def c3571 : CNF.Clause Nat := [(82, false), (108, true), (57, true)]
private theorem step3571 {a} (h : shot23_R5Cnf.Sat a) : (c3571).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1567) <|
  TrueClauses.cons (inputSat h 1866) <|
  TrueClauses.cons (inputSat h 1891) <|
  TrueClauses.cons (inputSat h 2152) <|
  TrueClauses.cons (inputSat h 2154) <|
  TrueClauses.cons (inputSat h 2162) <|
  TrueClauses.cons (inputSat h 2172) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 3468) <|
  TrueClauses.cons (inputSat h 1930) <|
  TrueClauses.nil

private def c3572 : CNF.Clause Nat := [(68, false), (57, true), (30, true)]
private theorem step3572 {a} (h : shot23_R5Cnf.Sat a) : (c3572).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1192) <|
  TrueClauses.cons (step3570 h) <|
  TrueClauses.nil

private def c3573 : CNF.Clause Nat := [(80, false), (103, true), (102, true), (51, true)]
private theorem step3573 {a} (h : shot23_R5Cnf.Sat a) : (c3573).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1463) <|
  TrueClauses.cons (inputSat h 1764) <|
  TrueClauses.cons (inputSat h 1787) <|
  TrueClauses.cons (inputSat h 2057) <|
  TrueClauses.cons (inputSat h 2074) <|
  TrueClauses.cons (inputSat h 2104) <|
  TrueClauses.cons (inputSat h 2106) <|
  TrueClauses.cons (inputSat h 3458) <|
  TrueClauses.cons (inputSat h 3418) <|
  TrueClauses.cons (inputSat h 1746) <|
  TrueClauses.nil

private def c3574 : CNF.Clause Nat := [(93, false), (103, true), (116, true), (125, true), (102, true)]
private theorem step3574 {a} (h : shot23_R5Cnf.Sat a) : (c3574).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2351) <|
  TrueClauses.cons (inputSat h 2368) <|
  TrueClauses.cons (inputSat h 2400) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2408) <|
  TrueClauses.cons (inputSat h 2410) <|
  TrueClauses.cons (inputSat h 3494) <|
  TrueClauses.cons (inputSat h 3476) <|
  TrueClauses.cons (inputSat h 2849) <|
  TrueClauses.nil

private def c3575 : CNF.Clause Nat := [(94, false), (116, true), (125, true), (108, true)]
private theorem step3575 {a} (h : shot23_R5Cnf.Sat a) : (c3575).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 2419) <|
  TrueClauses.cons (inputSat h 2427) <|
  TrueClauses.cons (inputSat h 2429) <|
  TrueClauses.cons (inputSat h 2431) <|
  TrueClauses.cons (inputSat h 2435) <|
  TrueClauses.cons (inputSat h 2439) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.cons (inputSat h 3496) <|
  TrueClauses.cons (inputSat h 2959) <|
  TrueClauses.nil

private def c3576 : CNF.Clause Nat := [(80, false), (102, true), (51, true)]
private theorem step3576 {a} (h : shot23_R5Cnf.Sat a) : (c3576).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2114) <|
  TrueClauses.cons (step3573 h) <|
  TrueClauses.nil

private def c3577 : CNF.Clause Nat := [(116, true), (80, true), (68, true), (82, true), (67, true), (125, true), (108, true), (102, true), (81, true)]
private theorem step3577 {a} (h : shot23_R5Cnf.Sat a) : (c3577).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3575 h) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.cons (inputSat h 2398) <|
  TrueClauses.cons (step3574 h) <|
  TrueClauses.nil

private def c3578 : CNF.Clause Nat := [(80, true), (68, true), (81, true), (82, true), (67, true), (125, true), (108, true), (102, true)]
private theorem step3578 {a} (h : shot23_R5Cnf.Sat a) : (c3578).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3577 h) <|
  TrueClauses.cons (inputSat h 2412) <|
  TrueClauses.cons (inputSat h 2437) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.nil

private def c3579 : CNF.Clause Nat := [(177, false), (228, false)]
private theorem step3579 {a} (h : shot23_R5Cnf.Sat a) : (c3579).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2150) <|
  TrueClauses.cons (inputSat h 2149) <|
  TrueClauses.cons (inputSat h 2148) <|
  TrueClauses.cons (inputSat h 2147) <|
  TrueClauses.cons (inputSat h 2146) <|
  TrueClauses.cons (inputSat h 2144) <|
  TrueClauses.cons (inputSat h 2142) <|
  TrueClauses.cons (inputSat h 2140) <|
  TrueClauses.cons (inputSat h 2139) <|
  TrueClauses.cons (inputSat h 2138) <|
  TrueClauses.cons (inputSat h 2136) <|
  TrueClauses.cons (inputSat h 2134) <|
  TrueClauses.cons (inputSat h 2132) <|
  TrueClauses.cons (inputSat h 2130) <|
  TrueClauses.cons (inputSat h 2129) <|
  TrueClauses.cons (inputSat h 2128) <|
  TrueClauses.cons (inputSat h 2126) <|
  TrueClauses.cons (inputSat h 2099) <|
  TrueClauses.cons (inputSat h 2077) <|
  TrueClauses.cons (inputSat h 2059) <|
  TrueClauses.cons (inputSat h 1890) <|
  TrueClauses.cons (inputSat h 1865) <|
  TrueClauses.cons (inputSat h 1840) <|
  TrueClauses.cons (inputSat h 1815) <|
  TrueClauses.cons (inputSat h 1790) <|
  TrueClauses.cons (inputSat h 1766) <|
  TrueClauses.cons (inputSat h 1566) <|
  TrueClauses.cons (inputSat h 1541) <|
  TrueClauses.cons (inputSat h 1516) <|
  TrueClauses.cons (inputSat h 1491) <|
  TrueClauses.cons (inputSat h 1465) <|
  TrueClauses.cons (inputSat h 1249) <|
  TrueClauses.cons (inputSat h 1223) <|
  TrueClauses.cons (inputSat h 1197) <|
  TrueClauses.cons (inputSat h 1171) <|
  TrueClauses.cons (inputSat h 81) <|
  TrueClauses.cons (inputSat h 30) <|
  TrueClauses.cons (inputSat h 900) <|
  TrueClauses.cons (inputSat h 909) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.cons (inputSat h 51) <|
  TrueClauses.cons (inputSat h 1427) <|
  TrueClauses.cons (inputSat h 1434) <|
  TrueClauses.cons (inputSat h 1440) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (inputSat h 1589) <|
  TrueClauses.cons (inputSat h 1599) <|
  TrueClauses.cons (inputSat h 1603) <|
  TrueClauses.cons (inputSat h 3439) <|
  TrueClauses.cons (inputSat h 3449) <|
  TrueClauses.cons (inputSat h 102) <|
  TrueClauses.cons (inputSat h 2614) <|
  TrueClauses.cons (inputSat h 108) <|
  TrueClauses.cons (inputSat h 3479) <|
  TrueClauses.cons (inputSat h 125) <|
  TrueClauses.cons (step3569 h) <|
  TrueClauses.cons (step3571 h) <|
  TrueClauses.cons (step3572 h) <|
  TrueClauses.cons (step3576 h) <|
  TrueClauses.cons (step3578 h) <|
  TrueClauses.nil

private def c3580 : CNF.Clause Nat := [(228, false)]
private theorem step3580 {a} (h : shot23_R5Cnf.Sat a) : (c3580).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1171) <|
  TrueClauses.cons (inputSat h 1197) <|
  TrueClauses.cons (inputSat h 1223) <|
  TrueClauses.cons (inputSat h 1249) <|
  TrueClauses.cons (inputSat h 1491) <|
  TrueClauses.cons (inputSat h 1516) <|
  TrueClauses.cons (inputSat h 1541) <|
  TrueClauses.cons (inputSat h 1566) <|
  TrueClauses.cons (inputSat h 1815) <|
  TrueClauses.cons (inputSat h 1840) <|
  TrueClauses.cons (inputSat h 1865) <|
  TrueClauses.cons (inputSat h 1890) <|
  TrueClauses.cons (inputSat h 2126) <|
  TrueClauses.cons (inputSat h 2128) <|
  TrueClauses.cons (step3567 h) <|
  TrueClauses.cons (step3579 h) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (inputSat h 935) <|
  TrueClauses.cons (inputSat h 944) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.nil

private def c3581 : CNF.Clause Nat := [(249, false), (226, true), (261, true), (241, true)]
private theorem step3581 {a} (h : shot23_R5Cnf.Sat a) : (c3581).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 2113) <|
  TrueClauses.cons (inputSat h 2355) <|
  TrueClauses.cons (inputSat h 2374) <|
  TrueClauses.cons (inputSat h 2397) <|
  TrueClauses.cons (inputSat h 2603) <|
  TrueClauses.cons (inputSat h 2605) <|
  TrueClauses.cons (inputSat h 2606) <|
  TrueClauses.cons (inputSat h 2611) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.nil

private def c3582 : CNF.Clause Nat := [(239, true), (262, true), (250, true), (252, true), (251, true), (240, true), (227, true), (186, true), (226, true), (261, true), (201, true), (241, true)]
private theorem step3582 {a} (h : shot23_R5Cnf.Sat a) : (c3582).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 1441) <|
  TrueClauses.cons (inputSat h 1467) <|
  TrueClauses.cons (inputSat h 1493) <|
  TrueClauses.cons (inputSat h 1770) <|
  TrueClauses.cons (inputSat h 1794) <|
  TrueClauses.cons (inputSat h 1819) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 1167) <|
  TrueClauses.cons (inputSat h 1193) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.nil

private def c3583 : CNF.Clause Nat := [(239, false), (240, true), (227, true), (210, true), (186, true), (226, true), (201, true), (241, true)]
private theorem step3583 {a} (h : shot23_R5Cnf.Sat a) : (c3583).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1442) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1494) <|
  TrueClauses.cons (inputSat h 1750) <|
  TrueClauses.cons (inputSat h 1772) <|
  TrueClauses.cons (inputSat h 1796) <|
  TrueClauses.cons (inputSat h 1821) <|
  TrueClauses.cons (inputSat h 1846) <|
  TrueClauses.cons (inputSat h 2050) <|
  TrueClauses.cons (inputSat h 2065) <|
  TrueClauses.cons (inputSat h 2157) <|
  TrueClauses.cons (inputSat h 2338) <|
  TrueClauses.cons (inputSat h 2350) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.cons (inputSat h 1150) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.cons (inputSat h 1185) <|
  TrueClauses.cons (inputSat h 1194) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.nil

private def c3584 : CNF.Clause Nat := [(262, false), (252, true), (268, true), (284, true), (273, true), (241, true), (255, true)]
private theorem step3584 {a} (h : shot23_R5Cnf.Sat a) : (c3584).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2461) <|
  TrueClauses.cons (inputSat h 2693) <|
  TrueClauses.cons (inputSat h 2718) <|
  TrueClauses.cons (inputSat h 2876) <|
  TrueClauses.cons (inputSat h 2878) <|
  TrueClauses.cons (inputSat h 2879) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 3483) <|
  TrueClauses.cons (inputSat h 2486) <|
  TrueClauses.cons (inputSat h 2487) <|
  TrueClauses.cons (inputSat h 2494) <|
  TrueClauses.cons (inputSat h 2495) <|
  TrueClauses.cons (inputSat h 2498) <|
  TrueClauses.cons (inputSat h 2499) <|
  TrueClauses.cons (inputSat h 3501) <|
  TrueClauses.cons (inputSat h 3197) <|
  TrueClauses.cons (inputSat h 3271) <|
  TrueClauses.cons (inputSat h 3503) <|
  TrueClauses.nil

private def c3585 : CNF.Clause Nat := [(243, false), (214, true), (201, true), (217, true), (241, true)]
private theorem step3585 {a} (h : shot23_R5Cnf.Sat a) : (c3585).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1550) <|
  TrueClauses.cons (inputSat h 1576) <|
  TrueClauses.cons (inputSat h 1853) <|
  TrueClauses.cons (inputSat h 1879) <|
  TrueClauses.cons (inputSat h 2165) <|
  TrueClauses.cons (inputSat h 2190) <|
  TrueClauses.cons (inputSat h 2447) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.nil

private def c3586 : CNF.Clause Nat := [(242, true), (272, true), (263, true), (253, true), (262, true), (252, true), (251, true), (239, true), (240, true), (227, true), (273, true), (241, true)]
private theorem step3586 {a} (h : shot23_R5Cnf.Sat a) : (c3586).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3463) <|
  TrueClauses.cons (inputSat h 2173) <|
  TrueClauses.cons (inputSat h 2177) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.nil

private def c3587 : CNF.Clause Nat := [(252, true), (251, true), (239, true), (240, true), (227, true), (186, true), (268, true), (226, true), (284, true), (261, true), (201, true), (273, true), (241, true), (255, true)]
private theorem step3587 {a} (h : shot23_R5Cnf.Sat a) : (c3587).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3584 h) <|
  TrueClauses.cons (step3582 h) <|
  TrueClauses.cons (inputSat h 1801) <|
  TrueClauses.cons (inputSat h 1827) <|
  TrueClauses.cons (inputSat h 2620) <|
  TrueClauses.cons (inputSat h 2627) <|
  TrueClauses.cons (inputSat h 2632) <|
  TrueClauses.cons (step3586 h) <|
  TrueClauses.cons (inputSat h 1852) <|
  TrueClauses.cons (inputSat h 2163) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.nil

private def c3588 : CNF.Clause Nat := [(252, false), (201, true), (217, true), (241, true)]
private theorem step3588 {a} (h : shot23_R5Cnf.Sat a) : (c3588).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1829) <|
  TrueClauses.cons (inputSat h 1855) <|
  TrueClauses.cons (inputSat h 1881) <|
  TrueClauses.cons (inputSat h 2169) <|
  TrueClauses.cons (inputSat h 2194) <|
  TrueClauses.cons (inputSat h 2453) <|
  TrueClauses.cons (inputSat h 2478) <|
  TrueClauses.cons (inputSat h 2660) <|
  TrueClauses.cons (inputSat h 2662) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 1546) <|
  TrueClauses.cons (inputSat h 1572) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.nil

private def c3589 : CNF.Clause Nat := [(240, true), (227, true), (210, true), (186, true), (268, true), (226, true), (179, true), (284, true), (261, true), (201, true), (273, true), (217, true), (241, true), (255, true)]
private theorem step3589 {a} (h : shot23_R5Cnf.Sat a) : (c3589).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3588 h) <|
  TrueClauses.cons (step3583 h) <|
  TrueClauses.cons (step3587 h) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 1828) <|
  TrueClauses.cons (inputSat h 1854) <|
  TrueClauses.cons (inputSat h 2167) <|
  TrueClauses.cons (inputSat h 2451) <|
  TrueClauses.cons (inputSat h 2638) <|
  TrueClauses.cons (inputSat h 2639) <|
  TrueClauses.cons (inputSat h 2647) <|
  TrueClauses.cons (inputSat h 2648) <|
  TrueClauses.cons (step3585 h) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.cons (inputSat h 1225) <|
  TrueClauses.cons (inputSat h 1251) <|
  TrueClauses.cons (inputSat h 1277) <|
  TrueClauses.cons (inputSat h 1545) <|
  TrueClauses.cons (inputSat h 1570) <|
  TrueClauses.cons (inputSat h 1869) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.cons (inputSat h 912) <|
  TrueClauses.cons (inputSat h 937) <|
  TrueClauses.cons (inputSat h 1181) <|
  TrueClauses.cons (inputSat h 3385) <|
  TrueClauses.nil

private def c3590 : CNF.Clause Nat := [(240, false), (201, true), (217, true), (241, true)]
private theorem step3590 {a} (h : shot23_R5Cnf.Sat a) : (c3590).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1547) <|
  TrueClauses.cons (inputSat h 1823) <|
  TrueClauses.cons (inputSat h 1848) <|
  TrueClauses.cons (inputSat h 1873) <|
  TrueClauses.cons (inputSat h 2159) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 2395) <|
  TrueClauses.cons (inputSat h 2396) <|
  TrueClauses.cons (inputSat h 2405) <|
  TrueClauses.cons (inputSat h 2406) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 1572) <|
  TrueClauses.nil

private def c3591 : CNF.Clause Nat := [(125, true), (102, true), (81, true), (80, true), (82, true), (68, true), (67, true)]
private theorem step3591 {a} (h : shot23_R5Cnf.Sat a) : (c3591).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3578 h) <|
  TrueClauses.cons (inputSat h 108) <|
  TrueClauses.cons (inputSat h 2199) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 2249) <|
  TrueClauses.cons (inputSat h 2458) <|
  TrueClauses.cons (inputSat h 2508) <|
  TrueClauses.cons (inputSat h 2533) <|
  TrueClauses.cons (inputSat h 2688) <|
  TrueClauses.cons (inputSat h 2713) <|
  TrueClauses.cons (inputSat h 2740) <|
  TrueClauses.cons (inputSat h 2742) <|
  TrueClauses.cons (inputSat h 2746) <|
  TrueClauses.cons (inputSat h 2748) <|
  TrueClauses.cons (inputSat h 2750) <|
  TrueClauses.cons (inputSat h 2752) <|
  TrueClauses.cons (inputSat h 2756) <|
  TrueClauses.cons (inputSat h 2758) <|
  TrueClauses.cons (inputSat h 2760) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 94) <|
  TrueClauses.cons (inputSat h 1874) <|
  TrueClauses.cons (inputSat h 2370) <|
  TrueClauses.cons (inputSat h 2392) <|
  TrueClauses.cons (inputSat h 2425) <|
  TrueClauses.cons (inputSat h 2427) <|
  TrueClauses.cons (inputSat h 2435) <|
  TrueClauses.cons (inputSat h 2437) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 3496) <|
  TrueClauses.cons (inputSat h 70) <|
  TrueClauses.cons (inputSat h 1246) <|
  TrueClauses.cons (inputSat h 1271) <|
  TrueClauses.cons (inputSat h 1536) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (inputSat h 1885) <|
  TrueClauses.cons (inputSat h 1887) <|
  TrueClauses.cons (inputSat h 126) <|
  TrueClauses.cons (inputSat h 3070) <|
  TrueClauses.cons (inputSat h 3118) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 3452) <|
  TrueClauses.cons (inputSat h 3494) <|
  TrueClauses.cons (inputSat h 3514) <|
  TrueClauses.cons (inputSat h 54) <|
  TrueClauses.cons (inputSat h 938) <|
  TrueClauses.cons (inputSat h 1157) <|
  TrueClauses.cons (inputSat h 1207) <|
  TrueClauses.cons (inputSat h 1445) <|
  TrueClauses.cons (inputSat h 1470) <|
  TrueClauses.cons (inputSat h 1503) <|
  TrueClauses.cons (inputSat h 86) <|
  TrueClauses.cons (inputSat h 2270) <|
  TrueClauses.cons (inputSat h 2280) <|
  TrueClauses.cons (inputSat h 114) <|
  TrueClauses.cons (inputSat h 137) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 3490) <|
  TrueClauses.cons (inputSat h 32) <|
  TrueClauses.cons (inputSat h 79) <|
  TrueClauses.cons (inputSat h 1437) <|
  TrueClauses.cons (inputSat h 1743) <|
  TrueClauses.cons (inputSat h 1762) <|
  TrueClauses.cons (inputSat h 2043) <|
  TrueClauses.cons (inputSat h 2055) <|
  TrueClauses.cons (inputSat h 121) <|
  TrueClauses.cons (inputSat h 3398) <|
  TrueClauses.cons (inputSat h 39) <|
  TrueClauses.cons (inputSat h 1124) <|
  TrueClauses.cons (inputSat h 3416) <|
  TrueClauses.cons (inputSat h 63) <|
  TrueClauses.cons (step3590 h) <|
  TrueClauses.cons (step3589 h) <|
  TrueClauses.cons (inputSat h 1539) <|
  TrueClauses.cons (inputSat h 1813) <|
  TrueClauses.cons (inputSat h 1838) <|
  TrueClauses.cons (inputSat h 1863) <|
  TrueClauses.cons (inputSat h 2101) <|
  TrueClauses.cons (inputSat h 2102) <|
  TrueClauses.cons (inputSat h 2112) <|
  TrueClauses.cons (inputSat h 2120) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.cons (step3585 h) <|
  TrueClauses.cons (inputSat h 1564) <|
  TrueClauses.cons (inputSat h 1565) <|
  TrueClauses.cons (inputSat h 1572) <|
  TrueClauses.cons (inputSat h 1573) <|
  TrueClauses.cons (inputSat h 1577) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 2532) <|
  TrueClauses.cons (inputSat h 2716) <|
  TrueClauses.cons (inputSat h 3451) <|
  TrueClauses.nil

private def c3592 : CNF.Clause Nat := [(227, false), (185, true), (176, true), (213, true)]
private theorem step3592 {a} (h : shot23_R5Cnf.Sat a) : (c3592).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1144) <|
  TrueClauses.cons (inputSat h 1170) <|
  TrueClauses.cons (inputSat h 1196) <|
  TrueClauses.cons (inputSat h 1439) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1489) <|
  TrueClauses.cons (inputSat h 1745) <|
  TrueClauses.cons (inputSat h 1765) <|
  TrueClauses.cons (inputSat h 2058) <|
  TrueClauses.cons (inputSat h 2075) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.cons (inputSat h 832) <|
  TrueClauses.cons (inputSat h 856) <|
  TrueClauses.cons (inputSat h 3379) <|
  TrueClauses.nil

private def c3593 : CNF.Clause Nat := [(212, true), (199, true), (187, true), (198, true), (188, true), (200, true), (186, true), (226, true), (201, true), (185, true), (176, true), (213, true)]
private theorem step3593 {a} (h : shot23_R5Cnf.Sat a) : (c3593).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3592 h) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.cons (inputSat h 867) <|
  TrueClauses.cons (inputSat h 1738) <|
  TrueClauses.cons (inputSat h 1809) <|
  TrueClauses.cons (inputSat h 3379) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.cons (inputSat h 832) <|
  TrueClauses.nil

private def c3594 : CNF.Clause Nat := [(199, true), (187, true), (198, true), (188, true), (200, true), (186, true), (226, true), (229, true), (201, true), (185, true), (176, true), (202, true), (213, true), (241, true)]
private theorem step3594 {a} (h : shot23_R5Cnf.Sat a) : (c3594).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3592 h) <|
  TrueClauses.cons (step3593 h) <|
  TrueClauses.cons (inputSat h 1756) <|
  TrueClauses.cons (inputSat h 1757) <|
  TrueClauses.cons (inputSat h 1773) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.cons (inputSat h 1220) <|
  TrueClauses.nil

private def c3595 : CNF.Clause Nat := [(199, false), (226, true), (227, true), (224, true), (213, true), (250, true)]
private theorem step3595 {a} (h : shot23_R5Cnf.Sat a) : (c3595).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1450) <|
  TrueClauses.cons (inputSat h 1452) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 1460) <|
  TrueClauses.cons (inputSat h 1466) <|
  TrueClauses.cons (inputSat h 1467) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 3439) <|
  TrueClauses.cons (inputSat h 3441) <|
  TrueClauses.cons (inputSat h 2605) <|
  TrueClauses.nil

private def c3596 : CNF.Clause Nat := [(187, false), (188, true), (201, true), (168, true), (176, true), (202, true)]
private theorem step3596 {a} (h : shot23_R5Cnf.Sat a) : (c3596).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 390) <|
  TrueClauses.cons (inputSat h 416) <|
  TrueClauses.cons (inputSat h 609) <|
  TrueClauses.cons (inputSat h 634) <|
  TrueClauses.cons (inputSat h 659) <|
  TrueClauses.cons (inputSat h 902) <|
  TrueClauses.cons (inputSat h 927) <|
  TrueClauses.cons (inputSat h 1148) <|
  TrueClauses.cons (inputSat h 1149) <|
  TrueClauses.cons (inputSat h 3351) <|
  TrueClauses.cons (inputSat h 3367) <|
  TrueClauses.cons (inputSat h 441) <|
  TrueClauses.nil

private def c3597 : CNF.Clause Nat := [(249, false), (226, true), (241, true)]
private theorem step3597 {a} (h : shot23_R5Cnf.Sat a) : (c3597).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2610) <|
  TrueClauses.cons (step3581 h) <|
  TrueClauses.nil

private def c3598 : CNF.Clause Nat := [(238, true), (239, true), (211, true), (225, true), (212, true), (200, true), (186, true), (249, true), (226, true), (227, true), (185, true), (224, true), (213, true), (250, true)]
private theorem step3598 {a} (h : shot23_R5Cnf.Sat a) : (c3598).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 3439) <|
  TrueClauses.cons (inputSat h 1417) <|
  TrueClauses.cons (inputSat h 1440) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.cons (inputSat h 3419) <|
  TrueClauses.cons (inputSat h 1166) <|
  TrueClauses.nil

private def c3599 : CNF.Clause Nat := [(239, true), (211, true), (225, true), (212, true), (200, true), (186, true), (226, true), (201, true), (227, true), (185, true), (224, true), (213, true), (250, true), (241, true)]
private theorem step3599 {a} (h : shot23_R5Cnf.Sat a) : (c3599).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3597 h) <|
  TrueClauses.cons (step3598 h) <|
  TrueClauses.cons (inputSat h 2352) <|
  TrueClauses.cons (inputSat h 2359) <|
  TrueClauses.cons (inputSat h 2360) <|
  TrueClauses.cons (inputSat h 2364) <|
  TrueClauses.cons (inputSat h 2365) <|
  TrueClauses.cons (step3582 h) <|
  TrueClauses.nil

private def c3600 : CNF.Clause Nat := [(239, false), (200, true), (186, true), (199, true), (226, true), (229, true), (201, true), (168, true), (185, true), (176, true), (202, true), (213, true), (241, true)]
private theorem step3600 {a} (h : shot23_R5Cnf.Sat a) : (c3600).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3592 h) <|
  TrueClauses.cons (inputSat h 1442) <|
  TrueClauses.cons (inputSat h 1821) <|
  TrueClauses.cons (inputSat h 1846) <|
  TrueClauses.cons (inputSat h 2369) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.cons (inputSat h 1194) <|
  TrueClauses.cons (step3596 h) <|
  TrueClauses.cons (step3594 h) <|
  TrueClauses.nil

private def c3601 : CNF.Clause Nat := [(185, true), (200, true), (186, true), (224, true), (250, true), (239, true), (211, true), (225, true), (212, true), (227, true), (241, true), (213, true), (226, true)]
private theorem step3601 {a} (h : shot23_R5Cnf.Sat a) : (c3601).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (step3597 h) <|
  TrueClauses.cons (step3599 h) <|
  TrueClauses.cons (step3598 h) <|
  TrueClauses.cons (inputSat h 1158) <|
  TrueClauses.cons (inputSat h 1423) <|
  TrueClauses.cons (inputSat h 1418) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.nil

private def c3602 : CNF.Clause Nat := [(201, false), (176, true), (188, true), (187, true), (175, true), (174, true), (165, true), (164, true), (200, true), (186, true), (199, true)]
private theorem step3602 {a} (h : shot23_R5Cnf.Sat a) : (c3602).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 642) <|
  TrueClauses.cons (inputSat h 914) <|
  TrueClauses.cons (inputSat h 3363) <|
  TrueClauses.nil

private def c3603 : CNF.Clause Nat := [(66, false), (90, true), (38, true)]
private theorem step3603 {a} (h : shot23_R5Cnf.Sat a) : (c3603).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1138) <|
  TrueClauses.cons (inputSat h 1430) <|
  TrueClauses.cons (inputSat h 1453) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1753) <|
  TrueClauses.cons (inputSat h 1783) <|
  TrueClauses.cons (inputSat h 1785) <|
  TrueClauses.cons (inputSat h 1793) <|
  TrueClauses.cons (inputSat h 3396) <|
  TrueClauses.cons (inputSat h 3438) <|
  TrueClauses.cons (inputSat h 1412) <|
  TrueClauses.nil

private def c3604 : CNF.Clause Nat := [(77, false), (66, true), (185, false)]
private theorem step3604 {a} (h : shot23_R5Cnf.Sat a) : (c3604).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1107) <|
  TrueClauses.cons (inputSat h 1098) <|
  TrueClauses.cons (inputSat h 1108) <|
  TrueClauses.cons (inputSat h 581) <|
  TrueClauses.cons (inputSat h 605) <|
  TrueClauses.cons (inputSat h 825) <|
  TrueClauses.cons (inputSat h 848) <|
  TrueClauses.cons (inputSat h 1100) <|
  TrueClauses.cons (inputSat h 1101) <|
  TrueClauses.cons (inputSat h 873) <|
  TrueClauses.cons (step3602 h) <|
  TrueClauses.cons (inputSat h 1115) <|
  TrueClauses.cons (inputSat h 1433) <|
  TrueClauses.cons (inputSat h 1739) <|
  TrueClauses.cons (inputSat h 1758) <|
  TrueClauses.cons (inputSat h 2041) <|
  TrueClauses.cons (inputSat h 2043) <|
  TrueClauses.cons (inputSat h 2048) <|
  TrueClauses.cons (inputSat h 2051) <|
  TrueClauses.cons (inputSat h 3418) <|
  TrueClauses.cons (step3576 h) <|
  TrueClauses.cons (inputSat h 884) <|
  TrueClauses.cons (inputSat h 1153) <|
  TrueClauses.cons (inputSat h 1178) <|
  TrueClauses.cons (inputSat h 1443) <|
  TrueClauses.cons (inputSat h 1445) <|
  TrueClauses.cons (inputSat h 1455) <|
  TrueClauses.cons (inputSat h 3440) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 3422) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 1217) <|
  TrueClauses.cons (inputSat h 1242) <|
  TrueClauses.cons (inputSat h 1532) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 3382) <|
  TrueClauses.cons (inputSat h 30) <|
  TrueClauses.cons (inputSat h 895) <|
  TrueClauses.cons (inputSat h 897) <|
  TrueClauses.cons (inputSat h 3363) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 630) <|
  TrueClauses.cons (inputSat h 631) <|
  TrueClauses.cons (inputSat h 638) <|
  TrueClauses.cons (inputSat h 639) <|
  TrueClauses.cons (inputSat h 643) <|
  TrueClauses.cons (inputSat h 44) <|
  TrueClauses.cons (inputSat h 3381) <|
  TrueClauses.cons (inputSat h 1556) <|
  TrueClauses.cons (inputSat h 1807) <|
  TrueClauses.cons (inputSat h 3385) <|
  TrueClauses.nil

private def c3605 : CNF.Clause Nat := [(52, false), (65, true), (51, true), (79, true), (66, true), (185, false)]
private theorem step3605 {a} (h : shot23_R5Cnf.Sat a) : (c3605).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3604 h) <|
  TrueClauses.cons (inputSat h 1107) <|
  TrueClauses.cons (inputSat h 1098) <|
  TrueClauses.cons (inputSat h 1108) <|
  TrueClauses.cons (inputSat h 581) <|
  TrueClauses.cons (inputSat h 605) <|
  TrueClauses.cons (inputSat h 825) <|
  TrueClauses.cons (inputSat h 848) <|
  TrueClauses.cons (inputSat h 1100) <|
  TrueClauses.cons (inputSat h 1101) <|
  TrueClauses.cons (inputSat h 873) <|
  TrueClauses.cons (step3602 h) <|
  TrueClauses.cons (inputSat h 1118) <|
  TrueClauses.cons (inputSat h 1117) <|
  TrueClauses.cons (inputSat h 1116) <|
  TrueClauses.cons (inputSat h 1115) <|
  TrueClauses.cons (inputSat h 1114) <|
  TrueClauses.cons (inputSat h 1112) <|
  TrueClauses.cons (inputSat h 1110) <|
  TrueClauses.cons (inputSat h 1105) <|
  TrueClauses.cons (inputSat h 1103) <|
  TrueClauses.cons (inputSat h 1402) <|
  TrueClauses.cons (inputSat h 1449) <|
  TrueClauses.cons (inputSat h 1455) <|
  TrueClauses.cons (inputSat h 1459) <|
  TrueClauses.cons (inputSat h 1463) <|
  TrueClauses.cons (inputSat h 3416) <|
  TrueClauses.cons (inputSat h 1730) <|
  TrueClauses.cons (inputSat h 3438) <|
  TrueClauses.cons (inputSat h 91) <|
  TrueClauses.cons (inputSat h 2349) <|
  TrueClauses.cons (inputSat h 2351) <|
  TrueClauses.cons (inputSat h 2356) <|
  TrueClauses.cons (inputSat h 2358) <|
  TrueClauses.cons (inputSat h 2363) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 2103) <|
  TrueClauses.cons (inputSat h 2338) <|
  TrueClauses.cons (inputSat h 2339) <|
  TrueClauses.cons (inputSat h 2343) <|
  TrueClauses.cons (inputSat h 2344) <|
  TrueClauses.cons (inputSat h 2347) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.cons (inputSat h 3478) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (inputSat h 1829) <|
  TrueClauses.cons (inputSat h 115) <|
  TrueClauses.cons (step3582 h) <|
  TrueClauses.nil

private def c3606 : CNF.Clause Nat := [(81, false), (67, true), (52, true), (65, true), (79, true), (66, true)]
private theorem step3606 {a} (h : shot23_R5Cnf.Sat a) : (c3606).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1490) <|
  TrueClauses.cons (inputSat h 2098) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.nil

private def c3607 : CNF.Clause Nat := [(53, false), (19, true), (52, true), (51, true), (38, true)]
private theorem step3607 {a} (h : shot23_R5Cnf.Sat a) : (c3607).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 861) <|
  TrueClauses.cons (inputSat h 886) <|
  TrueClauses.cons (inputSat h 911) <|
  TrueClauses.cons (inputSat h 1130) <|
  TrueClauses.cons (inputSat h 1155) <|
  TrueClauses.cons (inputSat h 1180) <|
  TrueClauses.cons (inputSat h 3378) <|
  TrueClauses.cons (inputSat h 3364) <|
  TrueClauses.cons (inputSat h 596) <|
  TrueClauses.nil

private def c3608 : CNF.Clause Nat := [(214, false), (65, true), (51, true), (79, true), (66, true), (185, false)]
private theorem step3608 {a} (h : shot23_R5Cnf.Sat a) : (c3608).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3605 h) <|
  TrueClauses.cons (inputSat h 1107) <|
  TrueClauses.cons (inputSat h 1098) <|
  TrueClauses.cons (inputSat h 1108) <|
  TrueClauses.cons (inputSat h 581) <|
  TrueClauses.cons (inputSat h 605) <|
  TrueClauses.cons (inputSat h 825) <|
  TrueClauses.cons (inputSat h 848) <|
  TrueClauses.cons (inputSat h 1100) <|
  TrueClauses.cons (inputSat h 1101) <|
  TrueClauses.cons (inputSat h 873) <|
  TrueClauses.cons (step3602 h) <|
  TrueClauses.cons (inputSat h 1118) <|
  TrueClauses.cons (inputSat h 1117) <|
  TrueClauses.cons (inputSat h 1116) <|
  TrueClauses.cons (inputSat h 1115) <|
  TrueClauses.cons (inputSat h 1114) <|
  TrueClauses.cons (inputSat h 1112) <|
  TrueClauses.cons (inputSat h 1110) <|
  TrueClauses.cons (inputSat h 1105) <|
  TrueClauses.cons (inputSat h 1103) <|
  TrueClauses.cons (inputSat h 38) <|
  TrueClauses.cons (inputSat h 67) <|
  TrueClauses.cons (inputSat h 919) <|
  TrueClauses.cons (inputSat h 1813) <|
  TrueClauses.cons (inputSat h 1819) <|
  TrueClauses.cons (inputSat h 1821) <|
  TrueClauses.cons (inputSat h 1823) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (inputSat h 1827) <|
  TrueClauses.cons (inputSat h 1828) <|
  TrueClauses.cons (inputSat h 1829) <|
  TrueClauses.cons (inputSat h 3363) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.cons (inputSat h 19) <|
  TrueClauses.cons (inputSat h 2347) <|
  TrueClauses.cons (step3582 h) <|
  TrueClauses.cons (inputSat h 115) <|
  TrueClauses.cons (step3607 h) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.cons (inputSat h 2106) <|
  TrueClauses.cons (inputSat h 2108) <|
  TrueClauses.cons (inputSat h 2114) <|
  TrueClauses.cons (inputSat h 2116) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (step3576 h) <|
  TrueClauses.cons (inputSat h 3478) <|
  TrueClauses.cons (inputSat h 2609) <|
  TrueClauses.nil

private def c3609 : CNF.Clause Nat := [(227, false), (185, false)]
private theorem step3609 {a} (h : shot23_R5Cnf.Sat a) : (c3609).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1118) <|
  TrueClauses.cons (inputSat h 1117) <|
  TrueClauses.cons (inputSat h 1116) <|
  TrueClauses.cons (inputSat h 1115) <|
  TrueClauses.cons (inputSat h 1114) <|
  TrueClauses.cons (inputSat h 1112) <|
  TrueClauses.cons (inputSat h 1110) <|
  TrueClauses.cons (inputSat h 1107) <|
  TrueClauses.cons (inputSat h 1105) <|
  TrueClauses.cons (inputSat h 1103) <|
  TrueClauses.cons (inputSat h 2103) <|
  TrueClauses.cons (inputSat h 2105) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.nil

private def c3610 : CNF.Clause Nat := [(54, false), (185, false)]
private theorem step3610 {a} (h : shot23_R5Cnf.Sat a) : (c3610).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1107) <|
  TrueClauses.cons (inputSat h 1098) <|
  TrueClauses.cons (inputSat h 1108) <|
  TrueClauses.cons (inputSat h 581) <|
  TrueClauses.cons (inputSat h 605) <|
  TrueClauses.cons (inputSat h 825) <|
  TrueClauses.cons (inputSat h 848) <|
  TrueClauses.cons (inputSat h 1100) <|
  TrueClauses.cons (inputSat h 1101) <|
  TrueClauses.cons (inputSat h 873) <|
  TrueClauses.cons (step3602 h) <|
  TrueClauses.cons (inputSat h 1118) <|
  TrueClauses.cons (inputSat h 1115) <|
  TrueClauses.cons (inputSat h 1105) <|
  TrueClauses.cons (inputSat h 1114) <|
  TrueClauses.cons (step3609 h) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.cons (inputSat h 1807) <|
  TrueClauses.cons (inputSat h 1805) <|
  TrueClauses.cons (inputSat h 1531) <|
  TrueClauses.cons (inputSat h 919) <|
  TrueClauses.cons (inputSat h 1556) <|
  TrueClauses.cons (inputSat h 1241) <|
  TrueClauses.cons (inputSat h 1216) <|
  TrueClauses.cons (inputSat h 945) <|
  TrueClauses.cons (inputSat h 3363) <|
  TrueClauses.cons (inputSat h 631) <|
  TrueClauses.cons (inputSat h 3385) <|
  TrueClauses.cons (inputSat h 44) <|
  TrueClauses.cons (inputSat h 19) <|
  TrueClauses.cons (inputSat h 888) <|
  TrueClauses.cons (inputSat h 913) <|
  TrueClauses.cons (inputSat h 938) <|
  TrueClauses.cons (inputSat h 1182) <|
  TrueClauses.cons (inputSat h 1207) <|
  TrueClauses.cons (inputSat h 1232) <|
  TrueClauses.cons (inputSat h 1497) <|
  TrueClauses.cons (inputSat h 1499) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 3366) <|
  TrueClauses.cons (inputSat h 656) <|
  TrueClauses.nil

private def c3611 : CNF.Clause Nat := [(68, false), (30, true)]
private theorem step3611 {a} (h : shot23_R5Cnf.Sat a) : (c3611).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 1843) <|
  TrueClauses.cons (inputSat h 1851) <|
  TrueClauses.cons (step3572 h) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.nil

private def c3612 : CNF.Clause Nat := [(81, false), (115, true)]
private theorem step3612 {a} (h : shot23_R5Cnf.Sat a) : (c3612).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2133) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2141) <|
  TrueClauses.cons (inputSat h 2143) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3480) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2719) <|
  TrueClauses.nil

private def c3613 : CNF.Clause Nat := [(214, false), (262, false), (224, true), (239, true), (185, true)]
private theorem step3613 {a} (h : shot23_R5Cnf.Sat a) : (c3613).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2626) <|
  TrueClauses.cons (inputSat h 2436) <|
  TrueClauses.cons (inputSat h 2123) <|
  TrueClauses.cons (inputSat h 2097) <|
  TrueClauses.cons (inputSat h 1140) <|
  TrueClauses.cons (inputSat h 1481) <|
  TrueClauses.cons (inputSat h 1738) <|
  TrueClauses.cons (inputSat h 1756) <|
  TrueClauses.cons (inputSat h 1778) <|
  TrueClauses.cons (inputSat h 1809) <|
  TrueClauses.cons (step3601 h) <|
  TrueClauses.nil

private def c3614 : CNF.Clause Nat := [(262, false), (224, true), (239, true), (185, true), (215, true)]
private theorem step3614 {a} (h : shot23_R5Cnf.Sat a) : (c3614).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 2097) <|
  TrueClauses.cons (inputSat h 2123) <|
  TrueClauses.cons (inputSat h 2175) <|
  TrueClauses.cons (inputSat h 2365) <|
  TrueClauses.cons (inputSat h 2411) <|
  TrueClauses.cons (inputSat h 2436) <|
  TrueClauses.cons (inputSat h 2611) <|
  TrueClauses.cons (inputSat h 2626) <|
  TrueClauses.cons (inputSat h 2645) <|
  TrueClauses.cons (inputSat h 2668) <|
  TrueClauses.cons (inputSat h 2845) <|
  TrueClauses.cons (inputSat h 2857) <|
  TrueClauses.cons (step3613 h) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 1784) <|
  TrueClauses.cons (inputSat h 1792) <|
  TrueClauses.cons (inputSat h 3459) <|
  TrueClauses.nil

private def c3615 : CNF.Clause Nat := [(213, false), (262, true), (282, true), (239, true), (253, true)]
private theorem step3615 {a} (h : shot23_R5Cnf.Sat a) : (c3615).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1786) <|
  TrueClauses.cons (inputSat h 1788) <|
  TrueClauses.cons (inputSat h 1791) <|
  TrueClauses.cons (inputSat h 1794) <|
  TrueClauses.cons (inputSat h 1798) <|
  TrueClauses.cons (inputSat h 1799) <|
  TrueClauses.cons (inputSat h 1801) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 1803) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 2859) <|
  TrueClauses.cons (inputSat h 2860) <|
  TrueClauses.cons (inputSat h 2866) <|
  TrueClauses.cons (inputSat h 2867) <|
  TrueClauses.cons (inputSat h 2872) <|
  TrueClauses.cons (inputSat h 3463) <|
  TrueClauses.cons (inputSat h 2457) <|
  TrueClauses.cons (inputSat h 2467) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 3497) <|
  TrueClauses.nil

private def c3616 : CNF.Clause Nat := [(261, false), (240, true), (241, true), (227, true), (226, true), (214, true), (213, true), (262, true), (239, true), (253, true), (215, true)]
private theorem step3616 {a} (h : shot23_R5Cnf.Sat a) : (c3616).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 2643) <|
  TrueClauses.cons (inputSat h 2666) <|
  TrueClauses.cons (inputSat h 2859) <|
  TrueClauses.cons (inputSat h 2866) <|
  TrueClauses.cons (inputSat h 2867) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (step3586 h) <|
  TrueClauses.cons (inputSat h 2163) <|
  TrueClauses.nil

private def c3617 : CNF.Clause Nat := [(252, false), (241, true), (68, false)]
private theorem step3617 {a} (h : shot23_R5Cnf.Sat a) : (c3617).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1851) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 1849) <|
  TrueClauses.cons (inputSat h 1843) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 84) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 1881) <|
  TrueClauses.cons (inputSat h 2169) <|
  TrueClauses.cons (inputSat h 2194) <|
  TrueClauses.cons (inputSat h 2453) <|
  TrueClauses.cons (inputSat h 2478) <|
  TrueClauses.cons (inputSat h 2662) <|
  TrueClauses.cons (inputSat h 2663) <|
  TrueClauses.cons (inputSat h 2672) <|
  TrueClauses.cons (inputSat h 2673) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.cons (inputSat h 1906) <|
  TrueClauses.nil

private def c3618 : CNF.Clause Nat := [(240, true), (238, true), (252, true), (241, true), (250, true), (227, true), (226, true), (214, true), (213, true), (262, true), (224, true), (239, true), (164, true), (253, true), (199, true), (215, true)]
private theorem step3618 {a} (h : shot23_R5Cnf.Sat a) : (c3618).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3597 h) <|
  TrueClauses.cons (step3616 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 1776) <|
  TrueClauses.cons (inputSat h 2071) <|
  TrueClauses.cons (inputSat h 2344) <|
  TrueClauses.cons (inputSat h 3439) <|
  TrueClauses.cons (inputSat h 839) <|
  TrueClauses.cons (inputSat h 864) <|
  TrueClauses.cons (inputSat h 1135) <|
  TrueClauses.cons (inputSat h 1160) <|
  TrueClauses.cons (inputSat h 1475) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 616) <|
  TrueClauses.cons (inputSat h 889) <|
  TrueClauses.cons (inputSat h 1183) <|
  TrueClauses.cons (step3602 h) <|
  TrueClauses.nil

private def c3619 : CNF.Clause Nat := [(240, false), (241, true), (68, false)]
private theorem step3619 {a} (h : shot23_R5Cnf.Sat a) : (c3619).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1843) <|
  TrueClauses.cons (inputSat h 1851) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1945) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 1217) <|
  TrueClauses.cons (inputSat h 1532) <|
  TrueClauses.cons (inputSat h 1242) <|
  TrueClauses.cons (step3611 h) <|
  TrueClauses.cons (inputSat h 895) <|
  TrueClauses.cons (inputSat h 897) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 1253) <|
  TrueClauses.cons (inputSat h 1920) <|
  TrueClauses.cons (inputSat h 1621) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1255) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 1642) <|
  TrueClauses.cons (inputSat h 2218) <|
  TrueClauses.cons (inputSat h 2208) <|
  TrueClauses.cons (inputSat h 2206) <|
  TrueClauses.cons (inputSat h 1652) <|
  TrueClauses.cons (inputSat h 3454) <|
  TrueClauses.cons (inputSat h 99) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 1849) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2698) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 119) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 84) <|
  TrueClauses.cons (inputSat h 1521) <|
  TrueClauses.cons (inputSat h 2159) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 2395) <|
  TrueClauses.cons (inputSat h 2396) <|
  TrueClauses.cons (inputSat h 2406) <|
  TrueClauses.cons (inputSat h 2413) <|
  TrueClauses.cons (inputSat h 2414) <|
  TrueClauses.cons (step3590 h) <|
  TrueClauses.cons (step3540 h) <|
  TrueClauses.cons (inputSat h 1898) <|
  TrueClauses.cons (inputSat h 1899) <|
  TrueClauses.cons (inputSat h 1906) <|
  TrueClauses.cons (inputSat h 1907) <|
  TrueClauses.cons (inputSat h 1911) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.cons (inputSat h 2798) <|
  TrueClauses.cons (inputSat h 2956) <|
  TrueClauses.cons (inputSat h 3471) <|
  TrueClauses.nil

private def c3620 : CNF.Clause Nat := [(240, true), (252, true), (215, true), (241, true), (250, true), (227, true), (226, true), (214, true), (213, true), (262, true), (224, true), (239, true), (164, true), (253, true), (199, true)]
private theorem step3620 {a} (h : shot23_R5Cnf.Sat a) : (c3620).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3618 h) <|
  TrueClauses.cons (inputSat h 1493) <|
  TrueClauses.cons (inputSat h 1770) <|
  TrueClauses.cons (inputSat h 2359) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 1518) <|
  TrueClauses.nil

private def c3621 : CNF.Clause Nat := [(241, true), (250, true), (227, true), (226, true), (214, true), (262, true), (224, true), (239, true), (164, true), (199, true), (68, false)]
private theorem step3621 {a} (h : shot23_R5Cnf.Sat a) : (c3621).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1851) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 1849) <|
  TrueClauses.cons (inputSat h 1843) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 2704) <|
  TrueClauses.cons (inputSat h 2698) <|
  TrueClauses.cons (inputSat h 2696) <|
  TrueClauses.cons (inputSat h 2706) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 2996) <|
  TrueClauses.cons (inputSat h 2988) <|
  TrueClauses.cons (inputSat h 3512) <|
  TrueClauses.cons (inputSat h 135) <|
  TrueClauses.cons (step3615 h) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (step3617 h) <|
  TrueClauses.cons (step3619 h) <|
  TrueClauses.cons (step3620 h) <|
  TrueClauses.nil

private def c3622 : CNF.Clause Nat := [(241, false), (262, true), (282, true), (266, true), (253, true)]
private theorem step3622 {a} (h : shot23_R5Cnf.Sat a) : (c3622).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2428) <|
  TrueClauses.cons (inputSat h 2432) <|
  TrueClauses.cons (inputSat h 2433) <|
  TrueClauses.cons (inputSat h 2438) <|
  TrueClauses.cons (inputSat h 2440) <|
  TrueClauses.cons (inputSat h 2441) <|
  TrueClauses.cons (inputSat h 2443) <|
  TrueClauses.cons (inputSat h 2444) <|
  TrueClauses.cons (inputSat h 2445) <|
  TrueClauses.cons (inputSat h 3497) <|
  TrueClauses.cons (inputSat h 3157) <|
  TrueClauses.cons (inputSat h 3242) <|
  TrueClauses.cons (inputSat h 3499) <|
  TrueClauses.nil

private def c3623 : CNF.Clause Nat := [(227, true), (226, true), (214, true), (262, true), (224, true), (239, true), (164, true), (199, true), (68, false)]
private theorem step3623 {a} (h : shot23_R5Cnf.Sat a) : (c3623).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1851) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 1849) <|
  TrueClauses.cons (inputSat h 1843) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 2698) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 119) <|
  TrueClauses.cons (inputSat h 2704) <|
  TrueClauses.cons (inputSat h 2696) <|
  TrueClauses.cons (inputSat h 2706) <|
  TrueClauses.cons (inputSat h 2996) <|
  TrueClauses.cons (inputSat h 2988) <|
  TrueClauses.cons (inputSat h 3512) <|
  TrueClauses.cons (inputSat h 135) <|
  TrueClauses.cons (step3622 h) <|
  TrueClauses.cons (step3619 h) <|
  TrueClauses.cons (step3617 h) <|
  TrueClauses.cons (step3615 h) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (step3621 h) <|
  TrueClauses.cons (inputSat h 1775) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 1492) <|
  TrueClauses.cons (inputSat h 1518) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.nil

private def c3624 : CNF.Clause Nat := [(226, true), (214, true), (262, true), (271, true), (224, true), (239, true), (164, true), (199, true), (68, false)]
private theorem step3624 {a} (h : shot23_R5Cnf.Sat a) : (c3624).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1851) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 1849) <|
  TrueClauses.cons (inputSat h 1843) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 2698) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 119) <|
  TrueClauses.cons (inputSat h 2704) <|
  TrueClauses.cons (inputSat h 2696) <|
  TrueClauses.cons (inputSat h 2706) <|
  TrueClauses.cons (inputSat h 2996) <|
  TrueClauses.cons (inputSat h 2988) <|
  TrueClauses.cons (inputSat h 3512) <|
  TrueClauses.cons (inputSat h 135) <|
  TrueClauses.cons (step3622 h) <|
  TrueClauses.cons (step3619 h) <|
  TrueClauses.cons (step3617 h) <|
  TrueClauses.cons (step3597 h) <|
  TrueClauses.cons (step3623 h) <|
  TrueClauses.cons (inputSat h 2105) <|
  TrueClauses.cons (inputSat h 2115) <|
  TrueClauses.cons (inputSat h 2117) <|
  TrueClauses.cons (inputSat h 2121) <|
  TrueClauses.cons (inputSat h 2122) <|
  TrueClauses.cons (inputSat h 2124) <|
  TrueClauses.cons (inputSat h 3477) <|
  TrueClauses.cons (inputSat h 3479) <|
  TrueClauses.cons (inputSat h 3058) <|
  TrueClauses.nil

private def c3625 : CNF.Clause Nat := [(226, false), (240, true), (252, true), (241, true), (262, true), (271, true), (239, true), (253, true)]
private theorem step3625 {a} (h : shot23_R5Cnf.Sat a) : (c3625).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2082) <|
  TrueClauses.cons (inputSat h 2089) <|
  TrueClauses.cons (inputSat h 2091) <|
  TrueClauses.cons (inputSat h 2093) <|
  TrueClauses.cons (inputSat h 2095) <|
  TrueClauses.cons (inputSat h 2096) <|
  TrueClauses.cons (inputSat h 3477) <|
  TrueClauses.cons (inputSat h 2904) <|
  TrueClauses.cons (inputSat h 3058) <|
  TrueClauses.cons (inputSat h 3479) <|
  TrueClauses.nil

private def c3626 : CNF.Clause Nat := [(54, true), (81, true), (53, true), (67, true), (80, true), (66, true)]
private theorem step3626 {a} (h : shot23_R5Cnf.Sat a) : (c3626).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3422) <|
  TrueClauses.cons (inputSat h 68) <|
  TrueClauses.cons (inputSat h 1192) <|
  TrueClauses.cons (inputSat h 1831) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 1843) <|
  TrueClauses.cons (inputSat h 1847) <|
  TrueClauses.cons (inputSat h 1849) <|
  TrueClauses.cons (inputSat h 1851) <|
  TrueClauses.cons (step3611 h) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 602) <|
  TrueClauses.cons (inputSat h 844) <|
  TrueClauses.cons (inputSat h 868) <|
  TrueClauses.cons (inputSat h 901) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 52) <|
  TrueClauses.cons (inputSat h 835) <|
  TrueClauses.cons (inputSat h 1128) <|
  TrueClauses.cons (inputSat h 1419) <|
  TrueClauses.cons (inputSat h 1449) <|
  TrueClauses.cons (inputSat h 1451) <|
  TrueClauses.cons (inputSat h 1459) <|
  TrueClauses.cons (inputSat h 1461) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 2637) <|
  TrueClauses.cons (inputSat h 2659) <|
  TrueClauses.cons (inputSat h 2692) <|
  TrueClauses.cons (inputSat h 2694) <|
  TrueClauses.cons (inputSat h 2696) <|
  TrueClauses.cons (inputSat h 2698) <|
  TrueClauses.cons (inputSat h 2702) <|
  TrueClauses.cons (inputSat h 2704) <|
  TrueClauses.cons (inputSat h 2706) <|
  TrueClauses.cons (inputSat h 3362) <|
  TrueClauses.cons (step3605 h) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 17) <|
  TrueClauses.cons (inputSat h 92) <|
  TrueClauses.cons (inputSat h 2337) <|
  TrueClauses.cons (inputSat h 2349) <|
  TrueClauses.cons (inputSat h 2384) <|
  TrueClauses.cons (inputSat h 119) <|
  TrueClauses.cons (inputSat h 2988) <|
  TrueClauses.cons (inputSat h 2996) <|
  TrueClauses.cons (inputSat h 3438) <|
  TrueClauses.cons (inputSat h 3494) <|
  TrueClauses.cons (inputSat h 3512) <|
  TrueClauses.cons (inputSat h 77) <|
  TrueClauses.cons (inputSat h 124) <|
  TrueClauses.cons (inputSat h 135) <|
  TrueClauses.cons (step3614 h) <|
  TrueClauses.cons (step3615 h) <|
  TrueClauses.cons (step3622 h) <|
  TrueClauses.cons (step3617 h) <|
  TrueClauses.cons (step3619 h) <|
  TrueClauses.cons (step3625 h) <|
  TrueClauses.cons (step3624 h) <|
  TrueClauses.cons (inputSat h 893) <|
  TrueClauses.cons (inputSat h 1140) <|
  TrueClauses.cons (inputSat h 1166) <|
  TrueClauses.cons (inputSat h 1191) <|
  TrueClauses.cons (inputSat h 1432) <|
  TrueClauses.cons (inputSat h 1481) <|
  TrueClauses.cons (inputSat h 1506) <|
  TrueClauses.cons (inputSat h 1531) <|
  TrueClauses.cons (inputSat h 1817) <|
  TrueClauses.cons (step3594 h) <|
  TrueClauses.nil

private def c3627 : CNF.Clause Nat := [(214, false), (241, true), (226, true), (54, false)]
private theorem step3627 {a} (h : shot23_R5Cnf.Sat a) : (c3627).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3610 h) <|
  TrueClauses.cons (inputSat h 54) <|
  TrueClauses.cons (inputSat h 893) <|
  TrueClauses.cons (inputSat h 1140) <|
  TrueClauses.cons (inputSat h 1166) <|
  TrueClauses.cons (inputSat h 1191) <|
  TrueClauses.cons (inputSat h 1432) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 1481) <|
  TrueClauses.cons (inputSat h 1531) <|
  TrueClauses.cons (inputSat h 1778) <|
  TrueClauses.cons (inputSat h 1817) <|
  TrueClauses.cons (step3594 h) <|
  TrueClauses.nil

private def c3628 : CNF.Clause Nat := [(198, true), (176, true), (188, true), (187, true), (186, true), (200, true), (229, true), (213, true), (199, true), (241, true), (226, true), (54, false)]
private theorem step3628 {a} (h : shot23_R5Cnf.Sat a) : (c3628).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3627 h) <|
  TrueClauses.cons (step3610 h) <|
  TrueClauses.cons (inputSat h 54) <|
  TrueClauses.cons (step3593 h) <|
  TrueClauses.cons (step3594 h) <|
  TrueClauses.cons (inputSat h 865) <|
  TrueClauses.cons (inputSat h 916) <|
  TrueClauses.cons (inputSat h 1210) <|
  TrueClauses.cons (inputSat h 3381) <|
  TrueClauses.nil

private def c3629 : CNF.Clause Nat := [(176, true), (188, true), (187, true), (186, true), (200, true), (229, true), (213, true), (199, true), (224, true), (215, true), (239, true), (241, true), (226, true), (54, false)]
private theorem step3629 {a} (h : shot23_R5Cnf.Sat a) : (c3629).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3627 h) <|
  TrueClauses.cons (step3610 h) <|
  TrueClauses.cons (inputSat h 54) <|
  TrueClauses.cons (step3592 h) <|
  TrueClauses.cons (step3628 h) <|
  TrueClauses.cons (inputSat h 1427) <|
  TrueClauses.cons (inputSat h 1429) <|
  TrueClauses.cons (inputSat h 1436) <|
  TrueClauses.cons (step3601 h) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 2399) <|
  TrueClauses.nil

private def c3630 : CNF.Clause Nat := [(92, false), (52, true), (53, true), (67, true), (80, true), (66, true)]
private theorem step3630 {a} (h : shot23_R5Cnf.Sat a) : (c3630).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1771) <|
  TrueClauses.cons (inputSat h 2083) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.nil

private def c3631 : CNF.Clause Nat := [(93, false), (124, true), (107, true)]
private theorem step3631 {a} (h : shot23_R5Cnf.Sat a) : (c3631).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2392) <|
  TrueClauses.cons (inputSat h 2394) <|
  TrueClauses.cons (inputSat h 2400) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2404) <|
  TrueClauses.cons (inputSat h 2408) <|
  TrueClauses.cons (inputSat h 2410) <|
  TrueClauses.cons (inputSat h 2412) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 3494) <|
  TrueClauses.cons (inputSat h 2932) <|
  TrueClauses.nil

private def c3632 : CNF.Clause Nat := [(93, true), (92, true), (82, true), (68, true), (81, true), (67, true), (80, true), (66, true)]
private theorem step3632 {a} (h : shot23_R5Cnf.Sat a) : (c3632).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 2425) <|
  TrueClauses.cons (inputSat h 2427) <|
  TrueClauses.cons (inputSat h 2435) <|
  TrueClauses.cons (inputSat h 2088) <|
  TrueClauses.cons (inputSat h 2090) <|
  TrueClauses.cons (step3591 h) <|
  TrueClauses.cons (inputSat h 3478) <|
  TrueClauses.cons (inputSat h 2865) <|
  TrueClauses.nil

private def c3633 : CNF.Clause Nat := [(227, false), (252, true), (239, true), (249, true), (241, true), (262, true), (271, true), (240, true)]
private theorem step3633 {a} (h : shot23_R5Cnf.Sat a) : (c3633).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2105) <|
  TrueClauses.cons (inputSat h 2115) <|
  TrueClauses.cons (inputSat h 2117) <|
  TrueClauses.cons (inputSat h 2120) <|
  TrueClauses.cons (inputSat h 2121) <|
  TrueClauses.cons (inputSat h 2122) <|
  TrueClauses.cons (inputSat h 2124) <|
  TrueClauses.cons (inputSat h 3477) <|
  TrueClauses.cons (inputSat h 3479) <|
  TrueClauses.cons (inputSat h 3058) <|
  TrueClauses.nil

private def c3634 : CNF.Clause Nat := [(229, true), (216, true), (213, true), (215, true), (227, true), (252, true), (239, true), (214, true), (241, true), (226, true), (230, true), (240, true)]
private theorem step3634 {a} (h : shot23_R5Cnf.Sat a) : (c3634).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 2451) <|
  TrueClauses.cons (inputSat h 2638) <|
  TrueClauses.cons (inputSat h 3445) <|
  TrueClauses.nil

private def c3635 : CNF.Clause Nat := [(213, true), (199, true), (215, true), (227, true), (252, true), (239, true), (214, true), (241, true), (226, true), (230, true), (212, true), (240, true), (201, true)]
private theorem step3635 {a} (h : shot23_R5Cnf.Sat a) : (c3635).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 1484) <|
  TrueClauses.cons (step3634 h) <|
  TrueClauses.cons (inputSat h 1492) <|
  TrueClauses.nil

private def c3636 : CNF.Clause Nat := [(213, false), (215, true), (227, true), (252, true), (239, true), (214, true), (241, true), (226, true), (262, true), (284, true), (256, true), (219, true), (264, true), (230, true), (240, true)]
private theorem step3636 {a} (h : shot23_R5Cnf.Sat a) : (c3636).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1781) <|
  TrueClauses.cons (inputSat h 1791) <|
  TrueClauses.cons (inputSat h 1794) <|
  TrueClauses.cons (inputSat h 1801) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 2691) <|
  TrueClauses.cons (step3615 h) <|
  TrueClauses.cons (inputSat h 3445) <|
  TrueClauses.cons (inputSat h 2737) <|
  TrueClauses.cons (inputSat h 2763) <|
  TrueClauses.cons (inputSat h 2970) <|
  TrueClauses.cons (inputSat h 2995) <|
  TrueClauses.cons (inputSat h 3138) <|
  TrueClauses.cons (inputSat h 3159) <|
  TrueClauses.cons (inputSat h 3179) <|
  TrueClauses.cons (inputSat h 3254) <|
  TrueClauses.cons (inputSat h 1902) <|
  TrueClauses.cons (inputSat h 1927) <|
  TrueClauses.cons (inputSat h 2213) <|
  TrueClauses.cons (inputSat h 2238) <|
  TrueClauses.cons (inputSat h 2447) <|
  TrueClauses.cons (inputSat h 2449) <|
  TrueClauses.cons (inputSat h 2450) <|
  TrueClauses.cons (inputSat h 3501) <|
  TrueClauses.cons (inputSat h 3451) <|
  TrueClauses.cons (inputSat h 2284) <|
  TrueClauses.nil

private def c3637 : CNF.Clause Nat := [(229, false), (243, true), (217, true), (216, true), (204, true), (203, true), (192, true), (190, true), (202, true), (256, true), (219, true), (191, true), (230, true)]
private theorem step3637 {a} (h : shot23_R5Cnf.Sat a) : (c3637).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1917) <|
  TrueClauses.cons (inputSat h 2155) <|
  TrueClauses.cons (inputSat h 2156) <|
  TrueClauses.cons (inputSat h 2166) <|
  TrueClauses.cons (inputSat h 2174) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 1626) <|
  TrueClauses.cons (inputSat h 1630) <|
  TrueClauses.cons (inputSat h 3451) <|
  TrueClauses.nil

private def c3638 : CNF.Clause Nat := [(215, true), (227, true), (252, true), (239, true), (214, true), (241, true), (226, true), (262, true), (284, true), (256, true), (219, true), (167, true), (264, true), (191, true), (175, true), (230, true), (212, true), (240, true), (201, true)]
private theorem step3638 {a} (h : shot23_R5Cnf.Sat a) : (c3638).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3636 h) <|
  TrueClauses.cons (step3635 h) <|
  TrueClauses.cons (inputSat h 614) <|
  TrueClauses.cons (inputSat h 640) <|
  TrueClauses.cons (inputSat h 885) <|
  TrueClauses.cons (inputSat h 910) <|
  TrueClauses.cons (inputSat h 1154) <|
  TrueClauses.cons (inputSat h 1179) <|
  TrueClauses.cons (inputSat h 1204) <|
  TrueClauses.cons (inputSat h 1444) <|
  TrueClauses.cons (inputSat h 1447) <|
  TrueClauses.cons (inputSat h 3365) <|
  TrueClauses.cons (inputSat h 933) <|
  TrueClauses.cons (inputSat h 936) <|
  TrueClauses.cons (inputSat h 943) <|
  TrueClauses.cons (inputSat h 944) <|
  TrueClauses.cons (inputSat h 947) <|
  TrueClauses.cons (inputSat h 948) <|
  TrueClauses.cons (step3585 h) <|
  TrueClauses.cons (step3637 h) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.nil

private def c3639 : CNF.Clause Nat := [(215, false), (214, true), (167, true), (175, true), (201, true)]
private theorem step3639 {a} (h : shot23_R5Cnf.Sat a) : (c3639).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 894) <|
  TrueClauses.cons (inputSat h 920) <|
  TrueClauses.cons (inputSat h 946) <|
  TrueClauses.cons (inputSat h 1167) <|
  TrueClauses.cons (inputSat h 1193) <|
  TrueClauses.cons (inputSat h 1218) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1483) <|
  TrueClauses.cons (inputSat h 1780) <|
  TrueClauses.cons (inputSat h 3381) <|
  TrueClauses.cons (inputSat h 607) <|
  TrueClauses.cons (inputSat h 632) <|
  TrueClauses.cons (inputSat h 3365) <|
  TrueClauses.nil

private def c3640 : CNF.Clause Nat := [(212, false), (252, true), (227, true), (240, true), (215, true), (239, true), (213, true), (214, true), (241, true), (226, true)]
private theorem step3640 {a} (h : shot23_R5Cnf.Sat a) : (c3640).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1114) <|
  TrueClauses.cons (inputSat h 1759) <|
  TrueClauses.cons (inputSat h 1770) <|
  TrueClauses.cons (inputSat h 1775) <|
  TrueClauses.cons (inputSat h 1776) <|
  TrueClauses.cons (step3614 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 2691) <|
  TrueClauses.cons (step3616 h) <|
  TrueClauses.nil

private def c3641 : CNF.Clause Nat := [(201, false), (230, true), (252, true), (227, true), (240, true), (215, true), (239, true), (213, true), (214, true), (241, true), (226, true)]
private theorem step3641 {a} (h : shot23_R5Cnf.Sat a) : (c3641).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1510) <|
  TrueClauses.cons (inputSat h 1518) <|
  TrueClauses.cons (step3634 h) <|
  TrueClauses.nil

private def c3642 : CNF.Clause Nat := [(28, false), (54, true), (82, true), (52, true)]
private theorem step3642 {a} (h : shot23_R5Cnf.Sat a) : (c3642).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 842) <|
  TrueClauses.cons (inputSat h 844) <|
  TrueClauses.cons (inputSat h 851) <|
  TrueClauses.cons (inputSat h 853) <|
  TrueClauses.cons (inputSat h 857) <|
  TrueClauses.cons (inputSat h 861) <|
  TrueClauses.cons (step3569 h) <|
  TrueClauses.cons (step3611 h) <|
  TrueClauses.cons (inputSat h 3382) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 1209) <|
  TrueClauses.cons (inputSat h 1219) <|
  TrueClauses.cons (inputSat h 1789) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.nil

private def c3643 : CNF.Clause Nat := [(66, false), (199, false)]
private theorem step3643 {a} (h : shot23_R5Cnf.Sat a) : (c3643).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 82) <|
  TrueClauses.cons (inputSat h 103) <|
  TrueClauses.cons (inputSat h 1777) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 1785) <|
  TrueClauses.cons (inputSat h 1787) <|
  TrueClauses.cons (inputSat h 1789) <|
  TrueClauses.cons (inputSat h 1793) <|
  TrueClauses.cons (inputSat h 1795) <|
  TrueClauses.cons (inputSat h 1797) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.cons (inputSat h 3460) <|
  TrueClauses.cons (inputSat h 2425) <|
  TrueClauses.nil

private def c3644 : CNF.Clause Nat := [(80, true), (93, true), (68, true), (81, true), (67, true), (199, false)]
private theorem step3644 {a} (h : shot23_R5Cnf.Sat a) : (c3644).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3643 h) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 82) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.cons (step3632 h) <|
  TrueClauses.cons (inputSat h 2370) <|
  TrueClauses.nil

private def c3645 : CNF.Clause Nat := [(40, false), (28, true), (199, false)]
private theorem step3645 {a} (h : shot23_R5Cnf.Sat a) : (c3645).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1154) <|
  TrueClauses.cons (inputSat h 885) <|
  TrueClauses.cons (inputSat h 910) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 1444) <|
  TrueClauses.cons (inputSat h 1446) <|
  TrueClauses.cons (inputSat h 1179) <|
  TrueClauses.cons (inputSat h 1204) <|
  TrueClauses.cons (inputSat h 1447) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 1250) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (inputSat h 655) <|
  TrueClauses.cons (inputSat h 860) <|
  TrueClauses.cons (inputSat h 589) <|
  TrueClauses.cons (inputSat h 640) <|
  TrueClauses.cons (inputSat h 614) <|
  TrueClauses.cons (inputSat h 388) <|
  TrueClauses.cons (inputSat h 414) <|
  TrueClauses.cons (inputSat h 3349) <|
  TrueClauses.cons (inputSat h 8) <|
  TrueClauses.cons (inputSat h 31) <|
  TrueClauses.cons (inputSat h 584) <|
  TrueClauses.cons (inputSat h 608) <|
  TrueClauses.cons (inputSat h 633) <|
  TrueClauses.cons (inputSat h 876) <|
  TrueClauses.cons (inputSat h 901) <|
  TrueClauses.cons (inputSat h 1145) <|
  TrueClauses.cons (inputSat h 1147) <|
  TrueClauses.cons (inputSat h 3348) <|
  TrueClauses.cons (inputSat h 3366) <|
  TrueClauses.cons (inputSat h 378) <|
  TrueClauses.nil

private def c3646 : CNF.Clause Nat := [(41, false), (68, true), (81, true), (67, true), (54, true), (199, false)]
private theorem step3646 {a} (h : shot23_R5Cnf.Sat a) : (c3646).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 2155) <|
  TrueClauses.cons (inputSat h 2153) <|
  TrueClauses.cons (inputSat h 1917) <|
  TrueClauses.cons (inputSat h 1892) <|
  TrueClauses.cons (inputSat h 1867) <|
  TrueClauses.cons (inputSat h 1250) <|
  TrueClauses.cons (inputSat h 1568) <|
  TrueClauses.cons (inputSat h 1593) <|
  TrueClauses.cons (inputSat h 1447) <|
  TrueClauses.cons (inputSat h 1276) <|
  TrueClauses.cons (inputSat h 1444) <|
  TrueClauses.cons (inputSat h 1446) <|
  TrueClauses.cons (inputSat h 1179) <|
  TrueClauses.cons (inputSat h 1204) <|
  TrueClauses.cons (inputSat h 910) <|
  TrueClauses.cons (inputSat h 885) <|
  TrueClauses.cons (inputSat h 1154) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (inputSat h 936) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 58) <|
  TrueClauses.cons (inputSat h 31) <|
  TrueClauses.cons (inputSat h 82) <|
  TrueClauses.cons (inputSat h 1172) <|
  TrueClauses.cons (inputSat h 1174) <|
  TrueClauses.cons (inputSat h 1184) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1269) <|
  TrueClauses.cons (inputSat h 1559) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 1858) <|
  TrueClauses.cons (inputSat h 1860) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.cons (inputSat h 961) <|
  TrueClauses.nil

private def c3647 : CNF.Clause Nat := [(68, true), (81, true), (67, true), (54, true), (199, false)]
private theorem step3647 {a} (h : shot23_R5Cnf.Sat a) : (c3647).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 52) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 82) <|
  TrueClauses.cons (step3642 h) <|
  TrueClauses.cons (step3645 h) <|
  TrueClauses.cons (step3643 h) <|
  TrueClauses.cons (inputSat h 1444) <|
  TrueClauses.cons (inputSat h 1446) <|
  TrueClauses.cons (inputSat h 1179) <|
  TrueClauses.cons (inputSat h 1204) <|
  TrueClauses.cons (inputSat h 910) <|
  TrueClauses.cons (inputSat h 1447) <|
  TrueClauses.cons (inputSat h 885) <|
  TrueClauses.cons (inputSat h 1154) <|
  TrueClauses.cons (inputSat h 1250) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (inputSat h 31) <|
  TrueClauses.cons (step3646 h) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 911) <|
  TrueClauses.cons (inputSat h 1205) <|
  TrueClauses.cons (inputSat h 1472) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1244) <|
  TrueClauses.nil

private def c3648 : CNF.Clause Nat := [(68, false), (67, true), (54, true), (199, false)]
private theorem step3648 {a} (h : shot23_R5Cnf.Sat a) : (c3648).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 52) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 82) <|
  TrueClauses.cons (step3642 h) <|
  TrueClauses.cons (step3645 h) <|
  TrueClauses.cons (step3643 h) <|
  TrueClauses.cons (inputSat h 1192) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.nil

private def c3649 : CNF.Clause Nat := [(67, true), (54, true), (199, false)]
private theorem step3649 {a} (h : shot23_R5Cnf.Sat a) : (c3649).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3643 h) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 103) <|
  TrueClauses.cons (inputSat h 52) <|
  TrueClauses.cons (step3648 h) <|
  TrueClauses.cons (step3647 h) <|
  TrueClauses.cons (inputSat h 2076) <|
  TrueClauses.cons (inputSat h 2098) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 2133) <|
  TrueClauses.cons (inputSat h 2141) <|
  TrueClauses.cons (step3606 h) <|
  TrueClauses.cons (inputSat h 3460) <|
  TrueClauses.cons (inputSat h 1769) <|
  TrueClauses.nil

private def c3650 : CNF.Clause Nat := [(83, false), (199, false)]
private theorem step3650 {a} (h : shot23_R5Cnf.Sat a) : (c3650).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 2627) <|
  TrueClauses.cons (inputSat h 2632) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1107) <|
  TrueClauses.cons (step3614 h) <|
  TrueClauses.cons (inputSat h 2620) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 2163) <|
  TrueClauses.cons (step3586 h) <|
  TrueClauses.cons (inputSat h 3107) <|
  TrueClauses.cons (inputSat h 2166) <|
  TrueClauses.cons (inputSat h 2165) <|
  TrueClauses.cons (inputSat h 2178) <|
  TrueClauses.cons (inputSat h 2177) <|
  TrueClauses.cons (inputSat h 2985) <|
  TrueClauses.cons (inputSat h 2174) <|
  TrueClauses.cons (inputSat h 2173) <|
  TrueClauses.cons (inputSat h 3109) <|
  TrueClauses.cons (inputSat h 3485) <|
  TrueClauses.cons (inputSat h 109) <|
  TrueClauses.cons (inputSat h 2155) <|
  TrueClauses.cons (inputSat h 2153) <|
  TrueClauses.cons (inputSat h 1917) <|
  TrueClauses.cons (inputSat h 1892) <|
  TrueClauses.cons (inputSat h 1867) <|
  TrueClauses.cons (inputSat h 1250) <|
  TrueClauses.cons (inputSat h 1568) <|
  TrueClauses.cons (inputSat h 1593) <|
  TrueClauses.cons (inputSat h 1447) <|
  TrueClauses.cons (inputSat h 1276) <|
  TrueClauses.cons (inputSat h 1444) <|
  TrueClauses.cons (inputSat h 1446) <|
  TrueClauses.cons (inputSat h 1179) <|
  TrueClauses.cons (inputSat h 1204) <|
  TrueClauses.cons (inputSat h 910) <|
  TrueClauses.cons (inputSat h 885) <|
  TrueClauses.cons (inputSat h 1154) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (inputSat h 936) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 58) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1893) <|
  TrueClauses.cons (inputSat h 1918) <|
  TrueClauses.cons (inputSat h 2179) <|
  TrueClauses.cons (inputSat h 2181) <|
  TrueClauses.cons (inputSat h 2191) <|
  TrueClauses.cons (inputSat h 2199) <|
  TrueClauses.cons (inputSat h 3470) <|
  TrueClauses.cons (inputSat h 3430) <|
  TrueClauses.cons (inputSat h 1957) <|
  TrueClauses.nil

private def c3651 : CNF.Clause Nat := [(95, false), (199, false)]
private theorem step3651 {a} (h : shot23_R5Cnf.Sat a) : (c3651).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 2627) <|
  TrueClauses.cons (inputSat h 2632) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1107) <|
  TrueClauses.cons (step3614 h) <|
  TrueClauses.cons (inputSat h 2620) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 2163) <|
  TrueClauses.cons (step3586 h) <|
  TrueClauses.cons (inputSat h 3107) <|
  TrueClauses.cons (inputSat h 2166) <|
  TrueClauses.cons (inputSat h 2165) <|
  TrueClauses.cons (inputSat h 2178) <|
  TrueClauses.cons (inputSat h 2177) <|
  TrueClauses.cons (inputSat h 2985) <|
  TrueClauses.cons (inputSat h 2174) <|
  TrueClauses.cons (inputSat h 2173) <|
  TrueClauses.cons (inputSat h 3109) <|
  TrueClauses.cons (inputSat h 3485) <|
  TrueClauses.cons (inputSat h 109) <|
  TrueClauses.cons (inputSat h 126) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 2456) <|
  TrueClauses.cons (inputSat h 2458) <|
  TrueClauses.cons (inputSat h 2462) <|
  TrueClauses.cons (inputSat h 2464) <|
  TrueClauses.cons (inputSat h 2466) <|
  TrueClauses.cons (inputSat h 3498) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 2986) <|
  TrueClauses.nil

private def c3652 : CNF.Clause Nat := [(94, false), (68, true), (81, true), (199, false)]
private theorem step3652 {a} (h : shot23_R5Cnf.Sat a) : (c3652).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1824) <|
  TrueClauses.cons (inputSat h 2110) <|
  TrueClauses.cons (inputSat h 2392) <|
  TrueClauses.cons (step3644 h) <|
  TrueClauses.nil

private def c3653 : CNF.Clause Nat := [(69, false), (199, false)]
private theorem step3653 {a} (h : shot23_R5Cnf.Sat a) : (c3653).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1509) <|
  TrueClauses.cons (inputSat h 1806) <|
  TrueClauses.cons (step3649 h) <|
  TrueClauses.nil

private def c3654 : CNF.Clause Nat := [(68, true), (81, true), (199, false)]
private theorem step3654 {a} (h : shot23_R5Cnf.Sat a) : (c3654).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3653 h) <|
  TrueClauses.cons (step3651 h) <|
  TrueClauses.cons (step3650 h) <|
  TrueClauses.cons (inputSat h 1457) <|
  TrueClauses.cons (inputSat h 1468) <|
  TrueClauses.cons (inputSat h 1464) <|
  TrueClauses.cons (inputSat h 1454) <|
  TrueClauses.cons (inputSat h 1458) <|
  TrueClauses.cons (inputSat h 1462) <|
  TrueClauses.cons (step3595 h) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 1469) <|
  TrueClauses.cons (inputSat h 1456) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2617) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 82) <|
  TrueClauses.cons (step3652 h) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.nil

private def c3655 : CNF.Clause Nat := [(81, true), (199, false)]
private theorem step3655 {a} (h : shot23_R5Cnf.Sat a) : (c3655).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3643 h) <|
  TrueClauses.cons (step3654 h) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1837) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.nil

private def c3656 : CNF.Clause Nat := [(199, false)]
private theorem step3656 {a} (h : shot23_R5Cnf.Sat a) : (c3656).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3655 h) <|
  TrueClauses.cons (inputSat h 1515) <|
  TrueClauses.cons (inputSat h 1814) <|
  TrueClauses.cons (step3649 h) <|
  TrueClauses.nil

private def c3657 : CNF.Clause Nat := [(201, true), (213, true), (240, true), (215, true), (227, true), (239, true), (214, true), (241, true), (226, true), (252, true), (230, true)]
private theorem step3657 {a} (h : shot23_R5Cnf.Sat a) : (c3657).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3635 h) <|
  TrueClauses.cons (step3640 h) <|
  TrueClauses.nil

private def c3658 : CNF.Clause Nat := [(229, false)]
private theorem step3658 {a} (h : shot23_R5Cnf.Sat a) : (c3658).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1518) <|
  TrueClauses.cons (inputSat h 1791) <|
  TrueClauses.cons (inputSat h 1817) <|
  TrueClauses.cons (inputSat h 1842) <|
  TrueClauses.cons (inputSat h 2078) <|
  TrueClauses.cons (inputSat h 2101) <|
  TrueClauses.cons (inputSat h 2153) <|
  TrueClauses.cons (inputSat h 2157) <|
  TrueClauses.cons (inputSat h 2159) <|
  TrueClauses.cons (inputSat h 2161) <|
  TrueClauses.cons (inputSat h 2169) <|
  TrueClauses.cons (step3657 h) <|
  TrueClauses.nil

private def c3659 : CNF.Clause Nat := [(230, true), (252, true), (226, true), (227, true), (240, true), (215, true), (239, true), (213, true), (214, true), (241, true)]
private theorem step3659 {a} (h : shot23_R5Cnf.Sat a) : (c3659).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3641 h) <|
  TrueClauses.cons (step3657 h) <|
  TrueClauses.nil

private def c3660 : CNF.Clause Nat := [(230, false), (81, false)]
private theorem step3660 {a} (h : shot23_R5Cnf.Sat a) : (c3660).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1611) <|
  TrueClauses.cons (inputSat h 1897) <|
  TrueClauses.cons (inputSat h 1885) <|
  TrueClauses.cons (inputSat h 1887) <|
  TrueClauses.cons (inputSat h 2715) <|
  TrueClauses.cons (inputSat h 2713) <|
  TrueClauses.cons (inputSat h 2506) <|
  TrueClauses.cons (inputSat h 3470) <|
  TrueClauses.cons (inputSat h 2268) <|
  TrueClauses.cons (inputSat h 1982) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 59) <|
  TrueClauses.cons (inputSat h 98) <|
  TrueClauses.cons (inputSat h 70) <|
  TrueClauses.cons (inputSat h 1277) <|
  TrueClauses.cons (inputSat h 1303) <|
  TrueClauses.cons (inputSat h 1570) <|
  TrueClauses.cons (inputSat h 1595) <|
  TrueClauses.cons (inputSat h 1620) <|
  TrueClauses.cons (inputSat h 1919) <|
  TrueClauses.cons (inputSat h 1944) <|
  TrueClauses.cons (inputSat h 2180) <|
  TrueClauses.cons (inputSat h 2182) <|
  TrueClauses.cons (inputSat h 2183) <|
  TrueClauses.cons (inputSat h 2192) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 1328) <|
  TrueClauses.nil

private def c3661 : CNF.Clause Nat := [(252, false), (215, true), (241, true), (81, false)]
private theorem step3661 {a} (h : shot23_R5Cnf.Sat a) : (c3661).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3660 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (inputSat h 1296) <|
  TrueClauses.cons (inputSat h 1271) <|
  TrueClauses.cons (inputSat h 1246) <|
  TrueClauses.cons (inputSat h 1839) <|
  TrueClauses.cons (inputSat h 1540) <|
  TrueClauses.cons (inputSat h 1515) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 955) <|
  TrueClauses.cons (inputSat h 3388) <|
  TrueClauses.cons (inputSat h 33) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 70) <|
  TrueClauses.cons (inputSat h 107) <|
  TrueClauses.cons (inputSat h 1881) <|
  TrueClauses.cons (inputSat h 2453) <|
  TrueClauses.cons (inputSat h 2478) <|
  TrueClauses.cons (inputSat h 2660) <|
  TrueClauses.cons (step3588 h) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 939) <|
  TrueClauses.cons (inputSat h 964) <|
  TrueClauses.cons (inputSat h 1233) <|
  TrueClauses.cons (inputSat h 1258) <|
  TrueClauses.cons (inputSat h 1498) <|
  TrueClauses.cons (inputSat h 1500) <|
  TrueClauses.cons (inputSat h 1501) <|
  TrueClauses.cons (inputSat h 1304) <|
  TrueClauses.cons (inputSat h 3387) <|
  TrueClauses.nil

private def c3662 : CNF.Clause Nat := [(240, true), (215, true), (239, true), (213, true), (214, true), (241, true), (226, true), (81, false)]
private theorem step3662 {a} (h : shot23_R5Cnf.Sat a) : (c3662).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3661 h) <|
  TrueClauses.cons (step3597 h) <|
  TrueClauses.cons (step3660 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 70) <|
  TrueClauses.cons (inputSat h 107) <|
  TrueClauses.cons (step3612 h) <|
  TrueClauses.cons (inputSat h 115) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.cons (inputSat h 1514) <|
  TrueClauses.cons (inputSat h 2112) <|
  TrueClauses.cons (inputSat h 2120) <|
  TrueClauses.cons (inputSat h 2124) <|
  TrueClauses.cons (step3633 h) <|
  TrueClauses.cons (step3585 h) <|
  TrueClauses.cons (inputSat h 2931) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.nil

private def c3663 : CNF.Clause Nat := [(240, false), (241, true), (217, true)]
private theorem step3663 {a} (h : shot23_R5Cnf.Sat a) : (c3663).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1521) <|
  TrueClauses.cons (step3590 h) <|
  TrueClauses.nil

private def c3664 : CNF.Clause Nat := [(239, true), (213, true), (214, true), (241, true), (226, true), (81, false)]
private theorem step3664 {a} (h : shot23_R5Cnf.Sat a) : (c3664).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 70) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (inputSat h 2133) <|
  TrueClauses.cons (inputSat h 2076) <|
  TrueClauses.cons (inputSat h 2141) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 2098) <|
  TrueClauses.cons (step3612 h) <|
  TrueClauses.cons (inputSat h 2625) <|
  TrueClauses.cons (inputSat h 3460) <|
  TrueClauses.cons (inputSat h 91) <|
  TrueClauses.cons (inputSat h 115) <|
  TrueClauses.cons (step3662 h) <|
  TrueClauses.cons (inputSat h 1838) <|
  TrueClauses.cons (inputSat h 1852) <|
  TrueClauses.cons (inputSat h 1854) <|
  TrueClauses.cons (inputSat h 1855) <|
  TrueClauses.cons (inputSat h 1856) <|
  TrueClauses.cons (inputSat h 3463) <|
  TrueClauses.cons (inputSat h 2627) <|
  TrueClauses.cons (inputSat h 2859) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.nil

private def c3665 : CNF.Clause Nat := [(213, true), (214, true), (241, true), (226, true), (81, false)]
private theorem step3665 {a} (h : shot23_R5Cnf.Sat a) : (c3665).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 70) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (inputSat h 2133) <|
  TrueClauses.cons (inputSat h 2076) <|
  TrueClauses.cons (inputSat h 2141) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 2098) <|
  TrueClauses.cons (step3612 h) <|
  TrueClauses.cons (inputSat h 2625) <|
  TrueClauses.cons (inputSat h 3460) <|
  TrueClauses.cons (inputSat h 2062) <|
  TrueClauses.cons (inputSat h 1789) <|
  TrueClauses.cons (inputSat h 1814) <|
  TrueClauses.cons (inputSat h 1769) <|
  TrueClauses.cons (step3606 h) <|
  TrueClauses.cons (inputSat h 1402) <|
  TrueClauses.cons (inputSat h 1748) <|
  TrueClauses.cons (inputSat h 2048) <|
  TrueClauses.cons (inputSat h 1419) <|
  TrueClauses.cons (inputSat h 3416) <|
  TrueClauses.cons (inputSat h 63) <|
  TrueClauses.cons (inputSat h 91) <|
  TrueClauses.cons (step3664 h) <|
  TrueClauses.cons (inputSat h 1442) <|
  TrueClauses.cons (inputSat h 1520) <|
  TrueClauses.cons (inputSat h 1750) <|
  TrueClauses.cons (inputSat h 1772) <|
  TrueClauses.cons (inputSat h 2050) <|
  TrueClauses.cons (inputSat h 2065) <|
  TrueClauses.cons (inputSat h 2107) <|
  TrueClauses.cons (inputSat h 2338) <|
  TrueClauses.cons (step3583 h) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.cons (inputSat h 1125) <|
  TrueClauses.nil

private def c3666 : CNF.Clause Nat := [(213, false), (241, true), (226, true), (81, false)]
private theorem step3666 {a} (h : shot23_R5Cnf.Sat a) : (c3666).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 70) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (step3612 h) <|
  TrueClauses.cons (inputSat h 2875) <|
  TrueClauses.cons (inputSat h 2893) <|
  TrueClauses.cons (inputSat h 2884) <|
  TrueClauses.cons (inputSat h 2886) <|
  TrueClauses.cons (inputSat h 2877) <|
  TrueClauses.cons (inputSat h 2731) <|
  TrueClauses.cons (inputSat h 3510) <|
  TrueClauses.cons (inputSat h 135) <|
  TrueClauses.cons (inputSat h 2133) <|
  TrueClauses.cons (inputSat h 2076) <|
  TrueClauses.cons (inputSat h 2141) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 2098) <|
  TrueClauses.cons (inputSat h 2625) <|
  TrueClauses.cons (inputSat h 3460) <|
  TrueClauses.cons (inputSat h 91) <|
  TrueClauses.cons (inputSat h 115) <|
  TrueClauses.cons (inputSat h 1788) <|
  TrueClauses.cons (inputSat h 1796) <|
  TrueClauses.cons (inputSat h 1801) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 1803) <|
  TrueClauses.cons (step3615 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 2691) <|
  TrueClauses.nil

private def c3667 : CNF.Clause Nat := [(241, true), (226, true), (81, false)]
private theorem step3667 {a} (h : shot23_R5Cnf.Sat a) : (c3667).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 2133) <|
  TrueClauses.cons (inputSat h 2076) <|
  TrueClauses.cons (inputSat h 2141) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 2098) <|
  TrueClauses.cons (step3612 h) <|
  TrueClauses.cons (inputSat h 2625) <|
  TrueClauses.cons (inputSat h 3460) <|
  TrueClauses.cons (inputSat h 1769) <|
  TrueClauses.cons (inputSat h 1789) <|
  TrueClauses.cons (inputSat h 1814) <|
  TrueClauses.cons (step3606 h) <|
  TrueClauses.cons (inputSat h 1419) <|
  TrueClauses.cons (step3605 h) <|
  TrueClauses.cons (step3666 h) <|
  TrueClauses.cons (step3665 h) <|
  TrueClauses.cons (inputSat h 893) <|
  TrueClauses.cons (inputSat h 1140) <|
  TrueClauses.cons (inputSat h 1166) <|
  TrueClauses.cons (inputSat h 1191) <|
  TrueClauses.cons (inputSat h 1432) <|
  TrueClauses.cons (inputSat h 1481) <|
  TrueClauses.cons (inputSat h 1506) <|
  TrueClauses.cons (inputSat h 1756) <|
  TrueClauses.cons (step3593 h) <|
  TrueClauses.nil

private def c3668 : CNF.Clause Nat := [(226, true), (81, false)]
private theorem step3668 {a} (h : shot23_R5Cnf.Sat a) : (c3668).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1246) <|
  TrueClauses.cons (inputSat h 1839) <|
  TrueClauses.cons (inputSat h 1540) <|
  TrueClauses.cons (inputSat h 1515) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (step3667 h) <|
  TrueClauses.cons (inputSat h 1496) <|
  TrueClauses.cons (inputSat h 1522) <|
  TrueClauses.cons (inputSat h 1548) <|
  TrueClauses.cons (inputSat h 1799) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (inputSat h 1850) <|
  TrueClauses.cons (inputSat h 2111) <|
  TrueClauses.cons (inputSat h 2371) <|
  TrueClauses.cons (inputSat h 2393) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 1162) <|
  TrueClauses.cons (inputSat h 1187) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.nil

private def c3669 : CNF.Clause Nat := [(81, false)]
private theorem step3669 {a} (h : shot23_R5Cnf.Sat a) : (c3669).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 1515) <|
  TrueClauses.cons (inputSat h 1540) <|
  TrueClauses.cons (inputSat h 1789) <|
  TrueClauses.cons (inputSat h 1814) <|
  TrueClauses.cons (inputSat h 1839) <|
  TrueClauses.cons (inputSat h 1864) <|
  TrueClauses.cons (inputSat h 2076) <|
  TrueClauses.cons (inputSat h 2098) <|
  TrueClauses.cons (inputSat h 2125) <|
  TrueClauses.cons (inputSat h 2127) <|
  TrueClauses.cons (inputSat h 2131) <|
  TrueClauses.cons (inputSat h 2133) <|
  TrueClauses.cons (inputSat h 2135) <|
  TrueClauses.cons (inputSat h 2137) <|
  TrueClauses.cons (inputSat h 2141) <|
  TrueClauses.cons (inputSat h 2145) <|
  TrueClauses.cons (step3612 h) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2625) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 3460) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1769) <|
  TrueClauses.cons (inputSat h 1246) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3606 h) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 859) <|
  TrueClauses.cons (inputSat h 884) <|
  TrueClauses.cons (inputSat h 1153) <|
  TrueClauses.cons (inputSat h 1178) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 637) <|
  TrueClauses.cons (inputSat h 662) <|
  TrueClauses.cons (inputSat h 687) <|
  TrueClauses.cons (inputSat h 905) <|
  TrueClauses.cons (inputSat h 930) <|
  TrueClauses.cons (inputSat h 3364) <|
  TrueClauses.cons (inputSat h 18) <|
  TrueClauses.cons (inputSat h 399) <|
  TrueClauses.cons (inputSat h 3352) <|
  TrueClauses.cons (inputSat h 11) <|
  TrueClauses.cons (step3668 h) <|
  TrueClauses.cons (inputSat h 1169) <|
  TrueClauses.cons (inputSat h 1195) <|
  TrueClauses.cons (inputSat h 1487) <|
  TrueClauses.cons (inputSat h 1512) <|
  TrueClauses.cons (inputSat h 1786) <|
  TrueClauses.cons (inputSat h 1811) <|
  TrueClauses.cons (inputSat h 1836) <|
  TrueClauses.cons (inputSat h 2075) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.cons (inputSat h 643) <|
  TrueClauses.cons (inputSat h 669) <|
  TrueClauses.cons (inputSat h 695) <|
  TrueClauses.cons (inputSat h 890) <|
  TrueClauses.cons (inputSat h 916) <|
  TrueClauses.cons (inputSat h 941) <|
  TrueClauses.cons (inputSat h 3365) <|
  TrueClauses.cons (inputSat h 383) <|
  TrueClauses.cons (inputSat h 408) <|
  TrueClauses.cons (inputSat h 3351) <|
  TrueClauses.nil

private def c3670 : CNF.Clause Nat := [(70, false), (55, true), (79, true)]
private theorem step3670 {a} (h : shot23_R5Cnf.Sat a) : (c3670).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 1833) <|
  TrueClauses.cons (inputSat h 1858) <|
  TrueClauses.cons (inputSat h 1891) <|
  TrueClauses.cons (inputSat h 1893) <|
  TrueClauses.cons (inputSat h 1901) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 1824) <|
  TrueClauses.cons (inputSat h 2110) <|
  TrueClauses.cons (inputSat h 2370) <|
  TrueClauses.cons (inputSat h 2392) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 1503) <|
  TrueClauses.nil

private def c3671 : CNF.Clause Nat := [(54, false), (67, true), (28, true), (79, true)]
private theorem step3671 {a} (h : shot23_R5Cnf.Sat a) : (c3671).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 888) <|
  TrueClauses.cons (inputSat h 1157) <|
  TrueClauses.cons (inputSat h 1182) <|
  TrueClauses.cons (inputSat h 1445) <|
  TrueClauses.cons (inputSat h 1470) <|
  TrueClauses.cons (inputSat h 1503) <|
  TrueClauses.cons (inputSat h 1513) <|
  TrueClauses.cons (inputSat h 3380) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.cons (inputSat h 1136) <|
  TrueClauses.nil

private def c3672 : CNF.Clause Nat := [(82, true), (54, true), (67, true), (68, true), (70, true), (85, true), (106, true), (55, true)]
private theorem step3672 {a} (h : shot23_R5Cnf.Sat a) : (c3672).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1860) <|
  TrueClauses.cons (inputSat h 1868) <|
  TrueClauses.cons (inputSat h 1870) <|
  TrueClauses.cons (inputSat h 1874) <|
  TrueClauses.cons (inputSat h 1876) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.cons (inputSat h 2506) <|
  TrueClauses.nil

private def c3673 : CNF.Clause Nat := [(43, false), (34, true), (11, true)]
private theorem step3673 {a} (h : shot23_R5Cnf.Sat a) : (c3673).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 664) <|
  TrueClauses.cons (inputSat h 689) <|
  TrueClauses.cons (inputSat h 714) <|
  TrueClauses.cons (inputSat h 932) <|
  TrueClauses.cons (inputSat h 957) <|
  TrueClauses.cons (inputSat h 982) <|
  TrueClauses.cons (inputSat h 1226) <|
  TrueClauses.cons (inputSat h 1228) <|
  TrueClauses.cons (inputSat h 3354) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 459) <|
  TrueClauses.nil

private def c3674 : CNF.Clause Nat := [(42, false), (11, true), (28, true)]
private theorem step3674 {a} (h : shot23_R5Cnf.Sat a) : (c3674).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 637) <|
  TrueClauses.cons (inputSat h 662) <|
  TrueClauses.cons (inputSat h 687) <|
  TrueClauses.cons (inputSat h 880) <|
  TrueClauses.cons (inputSat h 905) <|
  TrueClauses.cons (inputSat h 930) <|
  TrueClauses.cons (inputSat h 1147) <|
  TrueClauses.cons (inputSat h 1172) <|
  TrueClauses.cons (inputSat h 3364) <|
  TrueClauses.cons (inputSat h 3352) <|
  TrueClauses.cons (inputSat h 399) <|
  TrueClauses.nil

private def c3675 : CNF.Clause Nat := [(56, false), (70, true), (85, true)]
private theorem step3675 {a} (h : shot23_R5Cnf.Sat a) : (c3675).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1551) <|
  TrueClauses.cons (inputSat h 1553) <|
  TrueClauses.cons (inputSat h 1563) <|
  TrueClauses.cons (inputSat h 1569) <|
  TrueClauses.cons (inputSat h 1571) <|
  TrueClauses.cons (inputSat h 3430) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 1955) <|
  TrueClauses.nil

private def c3676 : CNF.Clause Nat := [(54, true), (68, true), (42, true), (43, true), (70, true), (85, true), (106, true), (55, true)]
private theorem step3676 {a} (h : shot23_R5Cnf.Sat a) : (c3676).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 1806) <|
  TrueClauses.cons (inputSat h 1866) <|
  TrueClauses.cons (step3672 h) <|
  TrueClauses.nil

private def c3677 : CNF.Clause Nat := [(54, false), (28, true), (79, true)]
private theorem step3677 {a} (h : shot23_R5Cnf.Sat a) : (c3677).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1505) <|
  TrueClauses.cons (step3671 h) <|
  TrueClauses.nil

private def c3678 : CNF.Clause Nat := [(54, true), (42, true), (55, true), (43, true), (70, true), (85, true), (106, true)]
private theorem step3678 {a} (h : shot23_R5Cnf.Sat a) : (c3678).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3676 h) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1837) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.nil

private def c3679 : CNF.Clause Nat := [(189, true), (226, false)]
private theorem step3679 {a} (h : shot23_R5Cnf.Sat a) : (c3679).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 2094) <|
  TrueClauses.cons (inputSat h 2087) <|
  TrueClauses.cons (inputSat h 2086) <|
  TrueClauses.cons (inputSat h 2075) <|
  TrueClauses.cons (inputSat h 1836) <|
  TrueClauses.cons (inputSat h 1811) <|
  TrueClauses.cons (inputSat h 1786) <|
  TrueClauses.cons (inputSat h 1512) <|
  TrueClauses.cons (inputSat h 1487) <|
  TrueClauses.cons (inputSat h 1195) <|
  TrueClauses.cons (inputSat h 1169) <|
  TrueClauses.cons (inputSat h 1143) <|
  TrueClauses.cons (inputSat h 79) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.cons (inputSat h 55) <|
  TrueClauses.cons (inputSat h 643) <|
  TrueClauses.cons (inputSat h 669) <|
  TrueClauses.cons (inputSat h 695) <|
  TrueClauses.cons (inputSat h 721) <|
  TrueClauses.cons (inputSat h 890) <|
  TrueClauses.cons (inputSat h 916) <|
  TrueClauses.cons (inputSat h 941) <|
  TrueClauses.cons (inputSat h 966) <|
  TrueClauses.cons (inputSat h 991) <|
  TrueClauses.cons (inputSat h 1235) <|
  TrueClauses.cons (inputSat h 1260) <|
  TrueClauses.cons (inputSat h 1285) <|
  TrueClauses.cons (inputSat h 1525) <|
  TrueClauses.cons (inputSat h 1527) <|
  TrueClauses.cons (inputSat h 1535) <|
  TrueClauses.cons (inputSat h 1537) <|
  TrueClauses.cons (inputSat h 1538) <|
  TrueClauses.cons (inputSat h 1545) <|
  TrueClauses.cons (inputSat h 1546) <|
  TrueClauses.cons (inputSat h 1549) <|
  TrueClauses.cons (inputSat h 1550) <|
  TrueClauses.cons (inputSat h 3381) <|
  TrueClauses.cons (inputSat h 3445) <|
  TrueClauses.cons (inputSat h 28) <|
  TrueClauses.cons (inputSat h 383) <|
  TrueClauses.cons (inputSat h 408) <|
  TrueClauses.cons (inputSat h 599) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 2505) <|
  TrueClauses.cons (inputSat h 2687) <|
  TrueClauses.cons (inputSat h 2689) <|
  TrueClauses.cons (inputSat h 3351) <|
  TrueClauses.cons (inputSat h 3449) <|
  TrueClauses.cons (inputSat h 11) <|
  TrueClauses.cons (inputSat h 434) <|
  TrueClauses.cons (inputSat h 85) <|
  TrueClauses.cons (inputSat h 3371) <|
  TrueClauses.cons (inputSat h 34) <|
  TrueClauses.cons (step3670 h) <|
  TrueClauses.cons (step3673 h) <|
  TrueClauses.cons (step3674 h) <|
  TrueClauses.cons (step3677 h) <|
  TrueClauses.cons (step3678 h) <|
  TrueClauses.nil

private def c3680 : CNF.Clause Nat := [(226, false)]
private theorem step3680 {a} (h : shot23_R5Cnf.Sat a) : (c3680).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 1487) <|
  TrueClauses.cons (inputSat h 1512) <|
  TrueClauses.cons (inputSat h 1786) <|
  TrueClauses.cons (inputSat h 1811) <|
  TrueClauses.cons (inputSat h 1836) <|
  TrueClauses.cons (inputSat h 2075) <|
  TrueClauses.cons (inputSat h 2086) <|
  TrueClauses.cons (inputSat h 2087) <|
  TrueClauses.cons (step3679 h) <|
  TrueClauses.cons (inputSat h 1210) <|
  TrueClauses.cons (inputSat h 1220) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.nil

private def c3681 : CNF.Clause Nat := [(202, true), (232, false)]
private theorem step3681 {a} (h : shot23_R5Cnf.Sat a) : (c3681).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 2240) <|
  TrueClauses.cons (inputSat h 2238) <|
  TrueClauses.cons (inputSat h 2207) <|
  TrueClauses.cons (inputSat h 2182) <|
  TrueClauses.cons (inputSat h 1923) <|
  TrueClauses.cons (inputSat h 1898) <|
  TrueClauses.cons (inputSat h 1872) <|
  TrueClauses.cons (inputSat h 1624) <|
  TrueClauses.cons (inputSat h 1599) <|
  TrueClauses.cons (inputSat h 1573) <|
  TrueClauses.cons (inputSat h 1305) <|
  TrueClauses.cons (inputSat h 1279) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 1243) <|
  TrueClauses.nil

private def c3682 : CNF.Clause Nat := [(232, false), (253, true)]
private theorem step3682 {a} (h : shot23_R5Cnf.Sat a) : (c3682).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1872) <|
  TrueClauses.cons (inputSat h 1898) <|
  TrueClauses.cons (inputSat h 2182) <|
  TrueClauses.cons (inputSat h 2207) <|
  TrueClauses.cons (inputSat h 2238) <|
  TrueClauses.cons (inputSat h 2240) <|
  TrueClauses.cons (inputSat h 2248) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 1533) <|
  TrueClauses.cons (inputSat h 1548) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.nil

private def c3683 : CNF.Clause Nat := [(202, false), (253, true)]
private theorem step3683 {a} (h : shot23_R5Cnf.Sat a) : (c3683).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1498) <|
  TrueClauses.cons (inputSat h 1531) <|
  TrueClauses.cons (inputSat h 1533) <|
  TrueClauses.cons (inputSat h 1535) <|
  TrueClauses.cons (inputSat h 1537) <|
  TrueClauses.cons (inputSat h 1539) <|
  TrueClauses.cons (inputSat h 1545) <|
  TrueClauses.cons (inputSat h 1547) <|
  TrueClauses.cons (inputSat h 1548) <|
  TrueClauses.cons (inputSat h 1549) <|
  TrueClauses.cons (step3588 h) <|
  TrueClauses.cons (inputSat h 3445) <|
  TrueClauses.nil

private def c3684 : CNF.Clause Nat := [(252, true), (214, true), (240, true), (241, true), (216, true), (230, true), (242, true), (215, true), (106, false)]
private theorem step3684 {a} (h : shot23_R5Cnf.Sat a) : (c3684).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3597 h) <|
  TrueClauses.cons (inputSat h 2702) <|
  TrueClauses.cons (inputSat h 2694) <|
  TrueClauses.cons (inputSat h 2692) <|
  TrueClauses.cons (inputSat h 2659) <|
  TrueClauses.cons (inputSat h 2637) <|
  TrueClauses.cons (inputSat h 2429) <|
  TrueClauses.cons (inputSat h 2404) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 3445) <|
  TrueClauses.cons (inputSat h 80) <|
  TrueClauses.cons (inputSat h 2107) <|
  TrueClauses.cons (inputSat h 2123) <|
  TrueClauses.cons (step3633 h) <|
  TrueClauses.cons (inputSat h 3462) <|
  TrueClauses.cons (inputSat h 124) <|
  TrueClauses.cons (inputSat h 2384) <|
  TrueClauses.cons (inputSat h 3494) <|
  TrueClauses.nil

private def c3685 : CNF.Clause Nat := [(252, false), (241, true), (216, true), (230, true), (217, true), (242, true), (215, true), (106, false)]
private theorem step3685 {a} (h : shot23_R5Cnf.Sat a) : (c3685).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 2706) <|
  TrueClauses.cons (inputSat h 2698) <|
  TrueClauses.cons (inputSat h 2696) <|
  TrueClauses.cons (inputSat h 2688) <|
  TrueClauses.cons (inputSat h 2686) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 2195) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (inputSat h 2478) <|
  TrueClauses.cons (inputSat h 2662) <|
  TrueClauses.cons (inputSat h 2663) <|
  TrueClauses.cons (inputSat h 2672) <|
  TrueClauses.cons (inputSat h 2673) <|
  TrueClauses.cons (inputSat h 2681) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 84) <|
  TrueClauses.cons (inputSat h 2217) <|
  TrueClauses.cons (inputSat h 2227) <|
  TrueClauses.cons (inputSat h 2231) <|
  TrueClauses.cons (inputSat h 3468) <|
  TrueClauses.cons (inputSat h 3485) <|
  TrueClauses.cons (inputSat h 2518) <|
  TrueClauses.cons (inputSat h 128) <|
  TrueClauses.cons (inputSat h 3500) <|
  TrueClauses.nil

private def c3686 : CNF.Clause Nat := [(97, false), (121, true), (73, true), (85, true)]
private theorem step3686 {a} (h : shot23_R5Cnf.Sat a) : (c3686).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1955) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (inputSat h 2500) <|
  TrueClauses.cons (inputSat h 2502) <|
  TrueClauses.cons (inputSat h 2510) <|
  TrueClauses.cons (inputSat h 2512) <|
  TrueClauses.cons (inputSat h 2520) <|
  TrueClauses.cons (inputSat h 3454) <|
  TrueClauses.cons (inputSat h 3490) <|
  TrueClauses.cons (inputSat h 2303) <|
  TrueClauses.nil

private def c3687 : CNF.Clause Nat := [(241, true), (216, true), (230, true), (217, true), (242, true), (215, true), (175, true), (106, false), (85, true), (70, true), (43, true), (55, true)]
private theorem step3687 {a} (h : shot23_R5Cnf.Sat a) : (c3687).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (step3683 h) <|
  TrueClauses.cons (step3682 h) <|
  TrueClauses.cons (inputSat h 2688) <|
  TrueClauses.cons (inputSat h 2686) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 2195) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (step3685 h) <|
  TrueClauses.cons (step3684 h) <|
  TrueClauses.cons (inputSat h 893) <|
  TrueClauses.cons (inputSat h 919) <|
  TrueClauses.cons (inputSat h 945) <|
  TrueClauses.cons (inputSat h 1140) <|
  TrueClauses.cons (inputSat h 1166) <|
  TrueClauses.cons (inputSat h 1191) <|
  TrueClauses.cons (inputSat h 1216) <|
  TrueClauses.cons (inputSat h 1241) <|
  TrueClauses.cons (inputSat h 1432) <|
  TrueClauses.cons (inputSat h 1481) <|
  TrueClauses.cons (inputSat h 1506) <|
  TrueClauses.cons (inputSat h 1556) <|
  TrueClauses.cons (inputSat h 1738) <|
  TrueClauses.cons (inputSat h 1756) <|
  TrueClauses.cons (inputSat h 1778) <|
  TrueClauses.cons (inputSat h 1809) <|
  TrueClauses.cons (inputSat h 1813) <|
  TrueClauses.cons (inputSat h 1819) <|
  TrueClauses.cons (inputSat h 1821) <|
  TrueClauses.cons (inputSat h 1827) <|
  TrueClauses.cons (inputSat h 1828) <|
  TrueClauses.cons (step3593 h) <|
  TrueClauses.cons (inputSat h 581) <|
  TrueClauses.cons (inputSat h 605) <|
  TrueClauses.cons (inputSat h 825) <|
  TrueClauses.cons (inputSat h 1103) <|
  TrueClauses.cons (inputSat h 1110) <|
  TrueClauses.cons (inputSat h 1116) <|
  TrueClauses.cons (inputSat h 3363) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.cons (inputSat h 631) <|
  TrueClauses.cons (inputSat h 2347) <|
  TrueClauses.cons (inputSat h 3385) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 44) <|
  TrueClauses.cons (inputSat h 1264) <|
  TrueClauses.cons (inputSat h 1266) <|
  TrueClauses.cons (inputSat h 1267) <|
  TrueClauses.cons (inputSat h 1274) <|
  TrueClauses.cons (inputSat h 1275) <|
  TrueClauses.cons (inputSat h 1278) <|
  TrueClauses.cons (inputSat h 2876) <|
  TrueClauses.cons (inputSat h 2879) <|
  TrueClauses.cons (inputSat h 2887) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 2265) <|
  TrueClauses.cons (inputSat h 2474) <|
  TrueClauses.cons (inputSat h 2476) <|
  TrueClauses.cons (inputSat h 2484) <|
  TrueClauses.cons (inputSat h 2494) <|
  TrueClauses.cons (inputSat h 2498) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (step3552 h) <|
  TrueClauses.cons (inputSat h 73) <|
  TrueClauses.cons (step3584 h) <|
  TrueClauses.cons (inputSat h 121) <|
  TrueClauses.cons (step3686 h) <|
  TrueClauses.cons (inputSat h 3468) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1870) <|
  TrueClauses.cons (inputSat h 3406) <|
  TrueClauses.nil

private def c3688 : CNF.Clause Nat := [(216, true), (230, true), (217, true), (242, true), (215, true), (175, true), (106, false), (85, true), (70, true), (43, true), (55, true)]
private theorem step3688 {a} (h : shot23_R5Cnf.Sat a) : (c3688).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 106) <|
  TrueClauses.cons (step3682 h) <|
  TrueClauses.cons (inputSat h 2706) <|
  TrueClauses.cons (inputSat h 2704) <|
  TrueClauses.cons (inputSat h 2702) <|
  TrueClauses.cons (inputSat h 2698) <|
  TrueClauses.cons (inputSat h 2696) <|
  TrueClauses.cons (inputSat h 2694) <|
  TrueClauses.cons (inputSat h 2688) <|
  TrueClauses.cons (inputSat h 2686) <|
  TrueClauses.cons (step3687 h) <|
  TrueClauses.cons (inputSat h 1496) <|
  TrueClauses.cons (inputSat h 1522) <|
  TrueClauses.cons (inputSat h 1799) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (inputSat h 2111) <|
  TrueClauses.cons (inputSat h 2211) <|
  TrueClauses.cons (inputSat h 2353) <|
  TrueClauses.cons (inputSat h 2371) <|
  TrueClauses.cons (inputSat h 2393) <|
  TrueClauses.cons (inputSat h 2422) <|
  TrueClauses.cons (inputSat h 2423) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 2426) <|
  TrueClauses.cons (inputSat h 2428) <|
  TrueClauses.cons (inputSat h 2432) <|
  TrueClauses.cons (inputSat h 2433) <|
  TrueClauses.cons (inputSat h 2434) <|
  TrueClauses.cons (inputSat h 2436) <|
  TrueClauses.cons (inputSat h 2438) <|
  TrueClauses.cons (inputSat h 2440) <|
  TrueClauses.cons (inputSat h 2441) <|
  TrueClauses.cons (inputSat h 2442) <|
  TrueClauses.cons (inputSat h 2443) <|
  TrueClauses.cons (inputSat h 2444) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 3449) <|
  TrueClauses.cons (inputSat h 1761) <|
  TrueClauses.cons (inputSat h 1768) <|
  TrueClauses.cons (inputSat h 1774) <|
  TrueClauses.cons (inputSat h 1933) <|
  TrueClauses.cons (inputSat h 1937) <|
  TrueClauses.cons (inputSat h 3459) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2854) <|
  TrueClauses.cons (inputSat h 119) <|
  TrueClauses.cons (inputSat h 3495) <|
  TrueClauses.cons (inputSat h 3500) <|
  TrueClauses.cons (inputSat h 134) <|
  TrueClauses.cons (inputSat h 3158) <|
  TrueClauses.cons (inputSat h 3510) <|
  TrueClauses.nil

private def c3689 : CNF.Clause Nat := [(68, false), (54, true)]
private theorem step3689 {a} (h : shot23_R5Cnf.Sat a) : (c3689).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 1482) <|
  TrueClauses.cons (inputSat h 1779) <|
  TrueClauses.cons (inputSat h 1804) <|
  TrueClauses.cons (inputSat h 1837) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.nil

private def c3690 : CNF.Clause Nat := [(216, false), (217, true), (56, false)]
private theorem step3690 {a} (h : shot23_R5Cnf.Sat a) : (c3690).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 1286) <|
  TrueClauses.cons (inputSat h 1563) <|
  TrueClauses.cons (inputSat h 1553) <|
  TrueClauses.cons (inputSat h 1551) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 46) <|
  TrueClauses.cons (inputSat h 85) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (inputSat h 973) <|
  TrueClauses.cons (inputSat h 999) <|
  TrueClauses.cons (inputSat h 1245) <|
  TrueClauses.cons (inputSat h 1270) <|
  TrueClauses.cons (inputSat h 1295) <|
  TrueClauses.cons (inputSat h 1585) <|
  TrueClauses.cons (inputSat h 1610) <|
  TrueClauses.cons (inputSat h 1861) <|
  TrueClauses.cons (inputSat h 1862) <|
  TrueClauses.cons (inputSat h 1871) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.cons (inputSat h 1024) <|
  TrueClauses.nil

private def c3691 : CNF.Clause Nat := [(206, false), (179, true), (205, true), (204, true), (191, true), (56, false)]
private theorem step3691 {a} (h : shot23_R5Cnf.Sat a) : (c3691).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1286) <|
  TrueClauses.cons (inputSat h 1261) <|
  TrueClauses.cons (inputSat h 967) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 1563) <|
  TrueClauses.cons (inputSat h 1553) <|
  TrueClauses.cons (inputSat h 1551) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 1013) <|
  TrueClauses.cons (inputSat h 992) <|
  TrueClauses.cons (inputSat h 745) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 46) <|
  TrueClauses.cons (inputSat h 751) <|
  TrueClauses.cons (inputSat h 776) <|
  TrueClauses.cons (inputSat h 998) <|
  TrueClauses.cons (inputSat h 1024) <|
  TrueClauses.cons (inputSat h 1048) <|
  TrueClauses.cons (inputSat h 1293) <|
  TrueClauses.cons (inputSat h 3373) <|
  TrueClauses.nil

private def c3692 : CNF.Clause Nat := [(192, false), (179, true), (190, true), (204, true), (191, true), (230, true), (216, true), (217, true), (215, true), (169, true), (177, true), (203, true)]
private theorem step3692 {a} (h : shot23_R5Cnf.Sat a) : (c3692).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 693) <|
  TrueClauses.cons (inputSat h 936) <|
  TrueClauses.cons (inputSat h 987) <|
  TrueClauses.cons (inputSat h 1203) <|
  TrueClauses.cons (inputSat h 1285) <|
  TrueClauses.cons (inputSat h 3369) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.cons (inputSat h 668) <|
  TrueClauses.nil

private def c3693 : CNF.Clause Nat := [(179, true), (205, true), (190, true), (204, true), (191, true), (218, true), (231, true), (230, true), (217, true), (215, true), (177, true), (56, false)]
private theorem step3693 {a} (h : shot23_R5Cnf.Sat a) : (c3693).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3690 h) <|
  TrueClauses.cons (inputSat h 1286) <|
  TrueClauses.cons (inputSat h 1261) <|
  TrueClauses.cons (inputSat h 967) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 1563) <|
  TrueClauses.cons (inputSat h 1553) <|
  TrueClauses.cons (inputSat h 1551) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 1013) <|
  TrueClauses.cons (inputSat h 992) <|
  TrueClauses.cons (inputSat h 745) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 46) <|
  TrueClauses.cons (inputSat h 85) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (step3691 h) <|
  TrueClauses.cons (step3692 h) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (inputSat h 991) <|
  TrueClauses.cons (inputSat h 1028) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.nil

private def c3694 : CNF.Clause Nat := [(205, true), (190, true), (204, true), (191, true), (218, true), (231, true), (230, true), (217, true), (215, true), (177, true), (56, false)]
private theorem step3694 {a} (h : shot23_R5Cnf.Sat a) : (c3694).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3690 h) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (step3693 h) <|
  TrueClauses.cons (inputSat h 962) <|
  TrueClauses.cons (inputSat h 966) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.nil

private def c3695 : CNF.Clause Nat := [(205, false), (204, true), (218, true), (231, true), (230, true), (216, true), (217, true), (215, true), (242, true), (203, true)]
private theorem step3695 {a} (h : shot23_R5Cnf.Sat a) : (c3695).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 1528) <|
  TrueClauses.cons (inputSat h 1628) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.nil

private def c3696 : CNF.Clause Nat := [(204, true), (191, true), (218, true), (231, true), (230, true), (217, true), (215, true), (177, true), (242, true), (56, false)]
private theorem step3696 {a} (h : shot23_R5Cnf.Sat a) : (c3696).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3690 h) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 1286) <|
  TrueClauses.cons (inputSat h 1563) <|
  TrueClauses.cons (inputSat h 1553) <|
  TrueClauses.cons (inputSat h 1551) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 46) <|
  TrueClauses.cons (inputSat h 85) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (step3695 h) <|
  TrueClauses.cons (step3694 h) <|
  TrueClauses.cons (inputSat h 958) <|
  TrueClauses.cons (inputSat h 1229) <|
  TrueClauses.cons (inputSat h 1235) <|
  TrueClauses.cons (step3691 h) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 1954) <|
  TrueClauses.nil

private def c3697 : CNF.Clause Nat := [(191, true), (218, true), (231, true), (230, true), (217, true), (215, true), (177, true), (242, true), (56, false)]
private theorem step3697 {a} (h : shot23_R5Cnf.Sat a) : (c3697).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3690 h) <|
  TrueClauses.cons (inputSat h 1286) <|
  TrueClauses.cons (inputSat h 1261) <|
  TrueClauses.cons (inputSat h 967) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 1563) <|
  TrueClauses.cons (inputSat h 1553) <|
  TrueClauses.cons (inputSat h 1551) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 1013) <|
  TrueClauses.cons (inputSat h 992) <|
  TrueClauses.cons (inputSat h 745) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (step3696 h) <|
  TrueClauses.cons (inputSat h 697) <|
  TrueClauses.cons (inputSat h 944) <|
  TrueClauses.cons (inputSat h 970) <|
  TrueClauses.cons (inputSat h 995) <|
  TrueClauses.cons (inputSat h 1213) <|
  TrueClauses.cons (inputSat h 1239) <|
  TrueClauses.cons (inputSat h 1501) <|
  TrueClauses.cons (inputSat h 1527) <|
  TrueClauses.cons (inputSat h 3369) <|
  TrueClauses.cons (inputSat h 3385) <|
  TrueClauses.cons (inputSat h 661) <|
  TrueClauses.nil

private def c3698 : CNF.Clause Nat := [(191, false), (230, true), (216, true), (217, true), (215, true), (242, true), (214, true), (203, true)]
private theorem step3698 {a} (h : shot23_R5Cnf.Sat a) : (c3698).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1176) <|
  TrueClauses.cons (inputSat h 1202) <|
  TrueClauses.cons (inputSat h 1227) <|
  TrueClauses.cons (inputSat h 1258) <|
  TrueClauses.cons (inputSat h 1260) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.cons (inputSat h 1496) <|
  TrueClauses.nil

private def c3699 : CNF.Clause Nat := [(231, true), (191, true), (230, true), (217, true), (215, true), (177, true), (266, true), (242, true), (56, false)]
private theorem step3699 {a} (h : shot23_R5Cnf.Sat a) : (c3699).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 85) <|
  TrueClauses.cons (step3697 h) <|
  TrueClauses.cons (inputSat h 1925) <|
  TrueClauses.cons (inputSat h 1929) <|
  TrueClauses.cons (inputSat h 1931) <|
  TrueClauses.cons (inputSat h 1933) <|
  TrueClauses.cons (inputSat h 1934) <|
  TrueClauses.cons (inputSat h 1935) <|
  TrueClauses.cons (inputSat h 1936) <|
  TrueClauses.cons (inputSat h 1937) <|
  TrueClauses.cons (inputSat h 1938) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 3471) <|
  TrueClauses.cons (inputSat h 2956) <|
  TrueClauses.nil

private def c3700 : CNF.Clause Nat := [(231, false), (258, true), (221, true), (232, true)]
private theorem step3700 {a} (h : shot23_R5Cnf.Sat a) : (c3700).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1622) <|
  TrueClauses.cons (inputSat h 1647) <|
  TrueClauses.cons (inputSat h 1921) <|
  TrueClauses.cons (inputSat h 1946) <|
  TrueClauses.cons (inputSat h 1971) <|
  TrueClauses.cons (inputSat h 2209) <|
  TrueClauses.cons (inputSat h 2210) <|
  TrueClauses.cons (inputSat h 2219) <|
  TrueClauses.cons (inputSat h 2220) <|
  TrueClauses.cons (inputSat h 2228) <|
  TrueClauses.cons (inputSat h 3433) <|
  TrueClauses.cons (inputSat h 1679) <|
  TrueClauses.cons (inputSat h 1683) <|
  TrueClauses.cons (inputSat h 3455) <|
  TrueClauses.nil

private def c3701 : CNF.Clause Nat := [(230, false), (56, false)]
private theorem step3701 {a} (h : shot23_R5Cnf.Sat a) : (c3701).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1567) <|
  TrueClauses.cons (inputSat h 1559) <|
  TrueClauses.cons (inputSat h 1569) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (inputSat h 1571) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2464) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 2466) <|
  TrueClauses.cons (inputSat h 2462) <|
  TrueClauses.cons (inputSat h 2456) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 2241) <|
  TrueClauses.cons (inputSat h 2249) <|
  TrueClauses.cons (inputSat h 2251) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 2986) <|
  TrueClauses.cons (inputSat h 3498) <|
  TrueClauses.cons (inputSat h 126) <|
  TrueClauses.cons (inputSat h 1524) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 1499) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1822) <|
  TrueClauses.cons (inputSat h 1812) <|
  TrueClauses.cons (inputSat h 2452) <|
  TrueClauses.cons (inputSat h 1824) <|
  TrueClauses.cons (inputSat h 1820) <|
  TrueClauses.cons (inputSat h 3462) <|
  TrueClauses.cons (inputSat h 104) <|
  TrueClauses.cons (inputSat h 95) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 2186) <|
  TrueClauses.cons (inputSat h 2190) <|
  TrueClauses.cons (inputSat h 2194) <|
  TrueClauses.cons (inputSat h 2196) <|
  TrueClauses.cons (inputSat h 2198) <|
  TrueClauses.cons (inputSat h 2200) <|
  TrueClauses.cons (inputSat h 2202) <|
  TrueClauses.cons (inputSat h 2203) <|
  TrueClauses.cons (inputSat h 2204) <|
  TrueClauses.cons (inputSat h 3483) <|
  TrueClauses.cons (inputSat h 2888) <|
  TrueClauses.cons (inputSat h 3088) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.nil

private def c3702 : CNF.Clause Nat := [(215, false), (56, false)]
private theorem step3702 {a} (h : shot23_R5Cnf.Sat a) : (c3702).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 1499) <|
  TrueClauses.cons (inputSat h 1567) <|
  TrueClauses.cons (inputSat h 1524) <|
  TrueClauses.cons (inputSat h 1559) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1455) <|
  TrueClauses.cons (step3642 h) <|
  TrueClauses.cons (inputSat h 1190) <|
  TrueClauses.cons (inputSat h 1165) <|
  TrueClauses.cons (inputSat h 1480) <|
  TrueClauses.cons (inputSat h 1236) <|
  TrueClauses.cons (inputSat h 1211) <|
  TrueClauses.cons (inputSat h 942) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.cons (inputSat h 868) <|
  TrueClauses.cons (inputSat h 3380) <|
  TrueClauses.cons (inputSat h 39) <|
  TrueClauses.cons (inputSat h 30) <|
  TrueClauses.cons (inputSat h 67) <|
  TrueClauses.cons (inputSat h 894) <|
  TrueClauses.cons (inputSat h 1167) <|
  TrueClauses.cons (inputSat h 1193) <|
  TrueClauses.cons (inputSat h 1218) <|
  TrueClauses.cons (inputSat h 1483) <|
  TrueClauses.cons (inputSat h 1508) <|
  TrueClauses.cons (inputSat h 1757) <|
  TrueClauses.cons (inputSat h 1780) <|
  TrueClauses.cons (inputSat h 1838) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.cons (inputSat h 3381) <|
  TrueClauses.cons (inputSat h 858) <|
  TrueClauses.nil

private def c3703 : CNF.Clause Nat := [(191, true), (56, false)]
private theorem step3703 {a} (h : shot23_R5Cnf.Sat a) : (c3703).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3702 h) <|
  TrueClauses.cons (step3701 h) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (step3675 h) <|
  TrueClauses.cons (inputSat h 85) <|
  TrueClauses.cons (inputSat h 2235) <|
  TrueClauses.cons (inputSat h 2233) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 1972) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 1286) <|
  TrueClauses.cons (inputSat h 1563) <|
  TrueClauses.cons (inputSat h 1553) <|
  TrueClauses.cons (inputSat h 1551) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.cons (inputSat h 1319) <|
  TrueClauses.cons (inputSat h 3434) <|
  TrueClauses.cons (inputSat h 74) <|
  TrueClauses.cons (inputSat h 2245) <|
  TrueClauses.cons (inputSat h 2241) <|
  TrueClauses.cons (inputSat h 1567) <|
  TrueClauses.cons (inputSat h 1559) <|
  TrueClauses.cons (inputSat h 1569) <|
  TrueClauses.cons (inputSat h 1571) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2466) <|
  TrueClauses.cons (inputSat h 2249) <|
  TrueClauses.cons (inputSat h 2456) <|
  TrueClauses.cons (inputSat h 2251) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 2980) <|
  TrueClauses.cons (inputSat h 2253) <|
  TrueClauses.cons (inputSat h 2243) <|
  TrueClauses.cons (inputSat h 2982) <|
  TrueClauses.cons (inputSat h 3490) <|
  TrueClauses.cons (inputSat h 111) <|
  TrueClauses.cons (step3700 h) <|
  TrueClauses.cons (inputSat h 1261) <|
  TrueClauses.cons (inputSat h 967) <|
  TrueClauses.cons (inputSat h 1013) <|
  TrueClauses.cons (inputSat h 992) <|
  TrueClauses.cons (inputSat h 745) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 1236) <|
  TrueClauses.cons (inputSat h 1524) <|
  TrueClauses.cons (inputSat h 1211) <|
  TrueClauses.cons (inputSat h 942) <|
  TrueClauses.cons (inputSat h 1499) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1190) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.cons (inputSat h 30) <|
  TrueClauses.cons (inputSat h 119) <|
  TrueClauses.cons (inputSat h 95) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (step3699 h) <|
  TrueClauses.cons (inputSat h 948) <|
  TrueClauses.cons (inputSat h 974) <|
  TrueClauses.cons (inputSat h 1000) <|
  TrueClauses.cons (inputSat h 1221) <|
  TrueClauses.cons (inputSat h 1247) <|
  TrueClauses.cons (inputSat h 1511) <|
  TrueClauses.cons (inputSat h 1537) <|
  TrueClauses.cons (inputSat h 1859) <|
  TrueClauses.cons (inputSat h 3385) <|
  TrueClauses.cons (inputSat h 661) <|
  TrueClauses.cons (inputSat h 686) <|
  TrueClauses.cons (inputSat h 3369) <|
  TrueClauses.nil

private def c3704 : CNF.Clause Nat := [(56, false)]
private theorem step3704 {a} (h : shot23_R5Cnf.Sat a) : (c3704).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 56) <|
  TrueClauses.cons (inputSat h 1499) <|
  TrueClauses.cons (inputSat h 1524) <|
  TrueClauses.cons (inputSat h 1557) <|
  TrueClauses.cons (inputSat h 1559) <|
  TrueClauses.cons (inputSat h 1561) <|
  TrueClauses.cons (inputSat h 1567) <|
  TrueClauses.cons (inputSat h 1569) <|
  TrueClauses.cons (inputSat h 1571) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 67) <|
  TrueClauses.cons (inputSat h 95) <|
  TrueClauses.cons (step3701 h) <|
  TrueClauses.cons (step3702 h) <|
  TrueClauses.cons (step3703 h) <|
  TrueClauses.cons (inputSat h 1270) <|
  TrueClauses.cons (inputSat h 1272) <|
  TrueClauses.cons (step3698 h) <|
  TrueClauses.nil

private def c3705 : CNF.Clause Nat := [(85, false), (25, true), (73, true), (44, true)]
private theorem step3705 {a} (h : shot23_R5Cnf.Sat a) : (c3705).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1623) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 1897) <|
  TrueClauses.cons (inputSat h 1922) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.cons (inputSat h 767) <|
  TrueClauses.cons (inputSat h 1011) <|
  TrueClauses.cons (inputSat h 1035) <|
  TrueClauses.cons (inputSat h 1280) <|
  TrueClauses.cons (inputSat h 1282) <|
  TrueClauses.cons (inputSat h 3376) <|
  TrueClauses.cons (inputSat h 3412) <|
  TrueClauses.cons (inputSat h 1070) <|
  TrueClauses.nil

private def c3706 : CNF.Clause Nat := [(58, true), (71, true), (72, true), (57, true), (70, true), (85, true), (73, true), (44, true)]
private theorem step3706 {a} (h : shot23_R5Cnf.Sat a) : (c3706).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.cons (inputSat h 3430) <|
  TrueClauses.cons (inputSat h 1292) <|
  TrueClauses.cons (inputSat h 2208) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.nil

private def c3707 : CNF.Clause Nat := [(83, false), (70, true), (85, true), (54, true), (67, true)]
private theorem step3707 {a} (h : shot23_R5Cnf.Sat a) : (c3707).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1544) <|
  TrueClauses.cons (inputSat h 2152) <|
  TrueClauses.cons (inputSat h 2195) <|
  TrueClauses.cons (step3672 h) <|
  TrueClauses.nil

private def c3708 : CNF.Clause Nat := [(71, true), (72, true), (57, true), (83, true), (70, true), (97, true), (85, true), (73, true), (44, true)]
private theorem step3708 {a} (h : shot23_R5Cnf.Sat a) : (c3708).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3706 h) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 1621) <|
  TrueClauses.nil

private def c3709 : CNF.Clause Nat := [(34, true), (71, false), (57, true), (25, true), (4, true), (44, true)]
private theorem step3709 {a} (h : shot23_R5Cnf.Sat a) : (c3709).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1613) <|
  TrueClauses.cons (inputSat h 1323) <|
  TrueClauses.cons (inputSat h 1298) <|
  TrueClauses.cons (inputSat h 3390) <|
  TrueClauses.cons (inputSat h 467) <|
  TrueClauses.cons (inputSat h 492) <|
  TrueClauses.cons (inputSat h 516) <|
  TrueClauses.cons (inputSat h 708) <|
  TrueClauses.cons (inputSat h 733) <|
  TrueClauses.cons (inputSat h 757) <|
  TrueClauses.cons (inputSat h 978) <|
  TrueClauses.cons (inputSat h 3344) <|
  TrueClauses.cons (inputSat h 3360) <|
  TrueClauses.cons (inputSat h 288) <|
  TrueClauses.nil

private def c3710 : CNF.Clause Nat := [(43, false), (19, true), (54, true), (67, true)]
private theorem step3710 {a} (h : shot23_R5Cnf.Sat a) : (c3710).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 664) <|
  TrueClauses.cons (inputSat h 907) <|
  TrueClauses.cons (inputSat h 932) <|
  TrueClauses.cons (inputSat h 1174) <|
  TrueClauses.cons (inputSat h 1199) <|
  TrueClauses.cons (inputSat h 1234) <|
  TrueClauses.cons (inputSat h 3366) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 886) <|
  TrueClauses.nil

private def c3711 : CNF.Clause Nat := [(32, false), (70, true), (242, true), (191, false)]
private theorem step3711 {a} (h : shot23_R5Cnf.Sat a) : (c3711).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 1262) <|
  TrueClauses.cons (inputSat h 1270) <|
  TrueClauses.cons (inputSat h 1268) <|
  TrueClauses.cons (inputSat h 1272) <|
  TrueClauses.cons (inputSat h 1277) <|
  TrueClauses.cons (step3698 h) <|
  TrueClauses.cons (inputSat h 67) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (step3627 h) <|
  TrueClauses.cons (inputSat h 1260) <|
  TrueClauses.cons (inputSat h 692) <|
  TrueClauses.cons (inputSat h 1227) <|
  TrueClauses.cons (inputSat h 1202) <|
  TrueClauses.cons (inputSat h 935) <|
  TrueClauses.cons (inputSat h 666) <|
  TrueClauses.cons (inputSat h 909) <|
  TrueClauses.cons (inputSat h 960) <|
  TrueClauses.cons (inputSat h 1176) <|
  TrueClauses.cons (inputSat h 1258) <|
  TrueClauses.cons (inputSat h 893) <|
  TrueClauses.cons (inputSat h 3367) <|
  TrueClauses.cons (inputSat h 19) <|
  TrueClauses.cons (step3710 h) <|
  TrueClauses.cons (inputSat h 44) <|
  TrueClauses.cons (inputSat h 1267) <|
  TrueClauses.cons (inputSat h 1274) <|
  TrueClauses.cons (inputSat h 1278) <|
  TrueClauses.cons (inputSat h 1264) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 2265) <|
  TrueClauses.cons (inputSat h 2474) <|
  TrueClauses.cons (inputSat h 1266) <|
  TrueClauses.cons (inputSat h 1275) <|
  TrueClauses.cons (inputSat h 1279) <|
  TrueClauses.cons (inputSat h 2476) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 73) <|
  TrueClauses.cons (inputSat h 1257) <|
  TrueClauses.cons (inputSat h 1254) <|
  TrueClauses.cons (inputSat h 742) <|
  TrueClauses.cons (inputSat h 766) <|
  TrueClauses.cons (inputSat h 1034) <|
  TrueClauses.cons (inputSat h 1010) <|
  TrueClauses.cons (inputSat h 985) <|
  TrueClauses.cons (inputSat h 1256) <|
  TrueClauses.cons (inputSat h 1076) <|
  TrueClauses.cons (inputSat h 3375) <|
  TrueClauses.cons (inputSat h 25) <|
  TrueClauses.cons (step3705 h) <|
  TrueClauses.cons (inputSat h 867) <|
  TrueClauses.cons (inputSat h 955) <|
  TrueClauses.cons (inputSat h 965) <|
  TrueClauses.cons (step3678 h) <|
  TrueClauses.cons (step3688 h) <|
  TrueClauses.nil

private def c3712 : CNF.Clause Nat := [(45, true), (57, true), (32, true), (70, true), (43, true), (25, true), (4, true), (44, true)]
private theorem step3712 {a} (h : shot23_R5Cnf.Sat a) : (c3712).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 3388) <|
  TrueClauses.cons (inputSat h 976) <|
  TrueClauses.cons (inputSat h 996) <|
  TrueClauses.cons (step3709 h) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.nil

private def c3713 : CNF.Clause Nat := [(57, true), (32, true), (70, true), (43, true), (25, true), (4, true), (73, true), (44, true)]
private theorem step3713 {a} (h : shot23_R5Cnf.Sat a) : (c3713).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3705 h) <|
  TrueClauses.cons (step3712 h) <|
  TrueClauses.cons (inputSat h 1290) <|
  TrueClauses.cons (inputSat h 1298) <|
  TrueClauses.cons (inputSat h 1300) <|
  TrueClauses.cons (step3706 h) <|
  TrueClauses.nil

private def c3714 : CNF.Clause Nat := [(70, true), (242, true), (191, false)]
private theorem step3714 {a} (h : shot23_R5Cnf.Sat a) : (c3714).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1262) <|
  TrueClauses.cons (inputSat h 1270) <|
  TrueClauses.cons (inputSat h 1268) <|
  TrueClauses.cons (inputSat h 1272) <|
  TrueClauses.cons (inputSat h 1277) <|
  TrueClauses.cons (step3698 h) <|
  TrueClauses.cons (inputSat h 67) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (step3627 h) <|
  TrueClauses.cons (inputSat h 1260) <|
  TrueClauses.cons (inputSat h 692) <|
  TrueClauses.cons (inputSat h 1227) <|
  TrueClauses.cons (inputSat h 1202) <|
  TrueClauses.cons (inputSat h 935) <|
  TrueClauses.cons (inputSat h 666) <|
  TrueClauses.cons (inputSat h 909) <|
  TrueClauses.cons (inputSat h 960) <|
  TrueClauses.cons (inputSat h 1176) <|
  TrueClauses.cons (inputSat h 1258) <|
  TrueClauses.cons (inputSat h 893) <|
  TrueClauses.cons (inputSat h 3367) <|
  TrueClauses.cons (inputSat h 19) <|
  TrueClauses.cons (step3710 h) <|
  TrueClauses.cons (inputSat h 1274) <|
  TrueClauses.cons (inputSat h 1278) <|
  TrueClauses.cons (inputSat h 1264) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 2484) <|
  TrueClauses.cons (inputSat h 2496) <|
  TrueClauses.cons (inputSat h 1813) <|
  TrueClauses.cons (inputSat h 1828) <|
  TrueClauses.cons (inputSat h 1829) <|
  TrueClauses.cons (inputSat h 1821) <|
  TrueClauses.cons (inputSat h 1823) <|
  TrueClauses.cons (inputSat h 1830) <|
  TrueClauses.cons (inputSat h 2488) <|
  TrueClauses.cons (inputSat h 3463) <|
  TrueClauses.cons (inputSat h 2497) <|
  TrueClauses.cons (inputSat h 2492) <|
  TrueClauses.cons (inputSat h 2494) <|
  TrueClauses.cons (inputSat h 2498) <|
  TrueClauses.cons (step3552 h) <|
  TrueClauses.cons (step3584 h) <|
  TrueClauses.cons (inputSat h 121) <|
  TrueClauses.cons (inputSat h 1267) <|
  TrueClauses.cons (inputSat h 2265) <|
  TrueClauses.cons (inputSat h 2474) <|
  TrueClauses.cons (inputSat h 1266) <|
  TrueClauses.cons (inputSat h 1275) <|
  TrueClauses.cons (inputSat h 1279) <|
  TrueClauses.cons (inputSat h 2476) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 73) <|
  TrueClauses.cons (inputSat h 44) <|
  TrueClauses.cons (inputSat h 1257) <|
  TrueClauses.cons (inputSat h 1254) <|
  TrueClauses.cons (inputSat h 742) <|
  TrueClauses.cons (inputSat h 766) <|
  TrueClauses.cons (inputSat h 1034) <|
  TrueClauses.cons (inputSat h 1010) <|
  TrueClauses.cons (inputSat h 985) <|
  TrueClauses.cons (inputSat h 1256) <|
  TrueClauses.cons (inputSat h 1076) <|
  TrueClauses.cons (inputSat h 3375) <|
  TrueClauses.cons (inputSat h 25) <|
  TrueClauses.cons (step3705 h) <|
  TrueClauses.cons (step3686 h) <|
  TrueClauses.cons (inputSat h 498) <|
  TrueClauses.cons (inputSat h 213) <|
  TrueClauses.cons (inputSat h 472) <|
  TrueClauses.cons (inputSat h 446) <|
  TrueClauses.cons (inputSat h 402) <|
  TrueClauses.cons (inputSat h 717) <|
  TrueClauses.cons (inputSat h 238) <|
  TrueClauses.cons (inputSat h 3341) <|
  TrueClauses.cons (inputSat h 4) <|
  TrueClauses.cons (step3707 h) <|
  TrueClauses.cons (step3711 h) <|
  TrueClauses.cons (step3713 h) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.nil

private def c3715 : CNF.Clause Nat := [(242, true), (230, true), (203, true), (217, true), (215, true), (191, false), (216, true)]
private theorem step3715 {a} (h : shot23_R5Cnf.Sat a) : (c3715).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3698 h) <|
  TrueClauses.cons (inputSat h 67) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (step3627 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (step3714 h) <|
  TrueClauses.cons (inputSat h 1536) <|
  TrueClauses.cons (inputSat h 1858) <|
  TrueClauses.cons (inputSat h 1891) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.nil

private def c3716 : CNF.Clause Nat := [(191, false)]
private theorem step3716 {a} (h : shot23_R5Cnf.Sat a) : (c3716).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1262) <|
  TrueClauses.cons (inputSat h 1264) <|
  TrueClauses.cons (inputSat h 1266) <|
  TrueClauses.cons (inputSat h 1268) <|
  TrueClauses.cons (inputSat h 1270) <|
  TrueClauses.cons (inputSat h 1272) <|
  TrueClauses.cons (inputSat h 1274) <|
  TrueClauses.cons (inputSat h 1275) <|
  TrueClauses.cons (inputSat h 1277) <|
  TrueClauses.cons (inputSat h 1278) <|
  TrueClauses.cons (inputSat h 1279) <|
  TrueClauses.cons (step3715 h) <|
  TrueClauses.cons (inputSat h 2447) <|
  TrueClauses.cons (inputSat h 2449) <|
  TrueClauses.cons (inputSat h 3429) <|
  TrueClauses.nil

private def c3717 : CNF.Clause Nat := [(70, false), (54, true)]
private theorem step3717 {a} (h : shot23_R5Cnf.Sat a) : (c3717).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1536) <|
  TrueClauses.cons (inputSat h 1858) <|
  TrueClauses.cons (inputSat h 1891) <|
  TrueClauses.cons (step3670 h) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1810) <|
  TrueClauses.nil

private def c3718 : CNF.Clause Nat := [(242, false), (252, true), (230, true), (190, true), (214, true)]
private theorem step3718 {a} (h : shot23_R5Cnf.Sat a) : (c3718).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 1523) <|
  TrueClauses.cons (inputSat h 1549) <|
  TrueClauses.cons (inputSat h 1575) <|
  TrueClauses.cons (inputSat h 1601) <|
  TrueClauses.cons (inputSat h 1852) <|
  TrueClauses.cons (inputSat h 1877) <|
  TrueClauses.cons (inputSat h 1902) <|
  TrueClauses.cons (inputSat h 2112) <|
  TrueClauses.cons (inputSat h 2372) <|
  TrueClauses.cons (inputSat h 2395) <|
  TrueClauses.cons (inputSat h 2420) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.cons (inputSat h 1214) <|
  TrueClauses.nil

private def c3719 : CNF.Clause Nat := [(202, false), (240, true), (241, true), (215, true), (252, true), (230, true), (214, true)]
private theorem step3719 {a} (h : shot23_R5Cnf.Sat a) : (c3719).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 1529) <|
  TrueClauses.cons (inputSat h 1539) <|
  TrueClauses.cons (step3683 h) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.cons (inputSat h 2381) <|
  TrueClauses.nil

private def c3720 : CNF.Clause Nat := [(201, false), (240, true), (241, true), (215, true), (252, true), (230, true), (214, true)]
private theorem step3720 {a} (h : shot23_R5Cnf.Sat a) : (c3720).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 1504) <|
  TrueClauses.cons (inputSat h 1514) <|
  TrueClauses.cons (inputSat h 1520) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.nil

private def c3721 : CNF.Clause Nat := [(241, true), (216, true), (215, true), (217, true), (252, true), (176, true), (230, true), (190, true), (214, true)]
private theorem step3721 {a} (h : shot23_R5Cnf.Sat a) : (c3721).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3718 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (step3719 h) <|
  TrueClauses.cons (step3720 h) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.cons (inputSat h 696) <|
  TrueClauses.cons (inputSat h 917) <|
  TrueClauses.cons (inputSat h 943) <|
  TrueClauses.cons (inputSat h 1186) <|
  TrueClauses.cons (inputSat h 1212) <|
  TrueClauses.cons (inputSat h 1474) <|
  TrueClauses.cons (step3596 h) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.nil

private def c3722 : CNF.Clause Nat := [(241, false), (281, true), (265, true), (252, true)]
private theorem step3722 {a} (h : shot23_R5Cnf.Sat a) : (c3722).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2426) <|
  TrueClauses.cons (inputSat h 2430) <|
  TrueClauses.cons (inputSat h 2432) <|
  TrueClauses.cons (inputSat h 2434) <|
  TrueClauses.cons (inputSat h 2436) <|
  TrueClauses.cons (inputSat h 2438) <|
  TrueClauses.cons (inputSat h 2440) <|
  TrueClauses.cons (inputSat h 2442) <|
  TrueClauses.cons (inputSat h 2443) <|
  TrueClauses.cons (inputSat h 2444) <|
  TrueClauses.cons (inputSat h 2445) <|
  TrueClauses.cons (inputSat h 3497) <|
  TrueClauses.cons (inputSat h 3495) <|
  TrueClauses.cons (inputSat h 3230) <|
  TrueClauses.nil

private def c3723 : CNF.Clause Nat := [(216, false), (241, true), (242, true), (265, true), (245, true), (230, true)]
private theorem step3723 {a} (h : shot23_R5Cnf.Sat a) : (c3723).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 1871) <|
  TrueClauses.cons (inputSat h 1872) <|
  TrueClauses.cons (inputSat h 1879) <|
  TrueClauses.cons (inputSat h 1880) <|
  TrueClauses.cons (inputSat h 1882) <|
  TrueClauses.cons (inputSat h 1883) <|
  TrueClauses.cons (inputSat h 1884) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.cons (inputSat h 2772) <|
  TrueClauses.cons (inputSat h 2929) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.nil

private def c3724 : CNF.Clause Nat := [(215, false), (238, true), (198, true), (214, true)]
private theorem step3724 {a} (h : shot23_R5Cnf.Sat a) : (c3724).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 1167) <|
  TrueClauses.cons (inputSat h 1193) <|
  TrueClauses.cons (inputSat h 1483) <|
  TrueClauses.cons (inputSat h 1508) <|
  TrueClauses.cons (inputSat h 1757) <|
  TrueClauses.cons (inputSat h 1780) <|
  TrueClauses.cons (inputSat h 1838) <|
  TrueClauses.cons (inputSat h 1846) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.cons (inputSat h 1135) <|
  TrueClauses.cons (inputSat h 1142) <|
  TrueClauses.cons (inputSat h 3419) <|
  TrueClauses.nil

private def c3725 : CNF.Clause Nat := [(67, false), (54, true)]
private theorem step3725 {a} (h : shot23_R5Cnf.Sat a) : (c3725).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 67) <|
  TrueClauses.cons (inputSat h 1165) <|
  TrueClauses.cons (inputSat h 1190) <|
  TrueClauses.cons (inputSat h 1215) <|
  TrueClauses.cons (inputSat h 1480) <|
  TrueClauses.cons (inputSat h 1530) <|
  TrueClauses.cons (inputSat h 1755) <|
  TrueClauses.cons (inputSat h 1777) <|
  TrueClauses.cons (inputSat h 1806) <|
  TrueClauses.cons (inputSat h 1810) <|
  TrueClauses.cons (inputSat h 1812) <|
  TrueClauses.cons (inputSat h 1816) <|
  TrueClauses.cons (inputSat h 1820) <|
  TrueClauses.cons (inputSat h 1822) <|
  TrueClauses.cons (inputSat h 1824) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 3426) <|
  TrueClauses.cons (inputSat h 43) <|
  TrueClauses.cons (inputSat h 907) <|
  TrueClauses.cons (inputSat h 1226) <|
  TrueClauses.cons (inputSat h 1228) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 1918) <|
  TrueClauses.cons (inputSat h 2179) <|
  TrueClauses.cons (inputSat h 2181) <|
  TrueClauses.cons (inputSat h 2187) <|
  TrueClauses.cons (inputSat h 2191) <|
  TrueClauses.cons (inputSat h 2195) <|
  TrueClauses.cons (inputSat h 2197) <|
  TrueClauses.cons (inputSat h 2199) <|
  TrueClauses.cons (step3569 h) <|
  TrueClauses.cons (inputSat h 3382) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.cons (inputSat h 3464) <|
  TrueClauses.cons (inputSat h 51) <|
  TrueClauses.cons (inputSat h 1435) <|
  TrueClauses.cons (inputSat h 29) <|
  TrueClauses.cons (inputSat h 1615) <|
  TrueClauses.cons (inputSat h 1625) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (inputSat h 2669) <|
  TrueClauses.cons (inputSat h 2671) <|
  TrueClauses.cons (inputSat h 2677) <|
  TrueClauses.cons (inputSat h 2679) <|
  TrueClauses.cons (inputSat h 3440) <|
  TrueClauses.cons (inputSat h 3452) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.cons (inputSat h 91) <|
  TrueClauses.cons (inputSat h 98) <|
  TrueClauses.cons (inputSat h 118) <|
  TrueClauses.cons (inputSat h 2961) <|
  TrueClauses.cons (inputSat h 2969) <|
  TrueClauses.cons (inputSat h 3510) <|
  TrueClauses.cons (inputSat h 134) <|
  TrueClauses.cons (step3718 h) <|
  TrueClauses.cons (step3722 h) <|
  TrueClauses.cons (step3723 h) <|
  TrueClauses.cons (step3724 h) <|
  TrueClauses.cons (step3721 h) <|
  TrueClauses.cons (inputSat h 1896) <|
  TrueClauses.cons (inputSat h 1898) <|
  TrueClauses.cons (inputSat h 1904) <|
  TrueClauses.cons (inputSat h 1906) <|
  TrueClauses.cons (inputSat h 1908) <|
  TrueClauses.cons (inputSat h 1909) <|
  TrueClauses.cons (inputSat h 1910) <|
  TrueClauses.cons (inputSat h 1911) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2929) <|
  TrueClauses.nil

private def c3726 : CNF.Clause Nat := [(91, false), (67, true)]
private theorem step3726 {a} (h : shot23_R5Cnf.Sat a) : (c3726).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 1793) <|
  TrueClauses.cons (inputSat h 2081) <|
  TrueClauses.cons (inputSat h 2104) <|
  TrueClauses.cons (inputSat h 2349) <|
  TrueClauses.cons (inputSat h 2351) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.nil

private def c3727 : CNF.Clause Nat := [(66, true), (80, true), (79, true), (238, true), (198, true), (176, true), (217, false), (54, true)]
private theorem step3727 {a} (h : shot23_R5Cnf.Sat a) : (c3727).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 1900) <|
  TrueClauses.cons (inputSat h 1859) <|
  TrueClauses.cons (inputSat h 1834) <|
  TrueClauses.cons (inputSat h 1808) <|
  TrueClauses.cons (inputSat h 1562) <|
  TrueClauses.cons (inputSat h 1537) <|
  TrueClauses.cons (inputSat h 1511) <|
  TrueClauses.cons (inputSat h 1247) <|
  TrueClauses.cons (inputSat h 1221) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.cons (inputSat h 53) <|
  TrueClauses.cons (inputSat h 1421) <|
  TrueClauses.cons (inputSat h 1443) <|
  TrueClauses.cons (inputSat h 1476) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.cons (inputSat h 686) <|
  TrueClauses.cons (inputSat h 1101) <|
  TrueClauses.cons (inputSat h 1122) <|
  TrueClauses.cons (inputSat h 1187) <|
  TrueClauses.cons (inputSat h 1189) <|
  TrueClauses.cons (inputSat h 1196) <|
  TrueClauses.cons (step3600 h) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.cons (inputSat h 93) <|
  TrueClauses.cons (inputSat h 2066) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 3419) <|
  TrueClauses.cons (inputSat h 2064) <|
  TrueClauses.cons (inputSat h 64) <|
  TrueClauses.cons (inputSat h 3418) <|
  TrueClauses.nil

private def c3728 : CNF.Clause Nat := [(83, false), (54, true)]
private theorem step3728 {a} (h : shot23_R5Cnf.Sat a) : (c3728).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (inputSat h 2181) <|
  TrueClauses.cons (step3707 h) <|
  TrueClauses.nil

private def c3729 : CNF.Clause Nat := [(98, false), (85, true), (54, true)]
private theorem step3729 {a} (h : shot23_R5Cnf.Sat a) : (c3729).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (inputSat h 1932) <|
  TrueClauses.cons (inputSat h 2218) <|
  TrueClauses.cons (inputSat h 2500) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.nil

private def c3730 : CNF.Clause Nat := [(97, true), (71, true), (85, true), (99, true), (118, true), (54, true)]
private theorem step3730 {a} (h : shot23_R5Cnf.Sat a) : (c3730).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3729 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2208) <|
  TrueClauses.cons (inputSat h 2222) <|
  TrueClauses.cons (inputSat h 2224) <|
  TrueClauses.cons (inputSat h 2226) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.cons (inputSat h 3472) <|
  TrueClauses.cons (inputSat h 2799) <|
  TrueClauses.nil

private def c3731 : CNF.Clause Nat := [(134, false), (97, false), (118, true), (93, true), (80, true), (54, true)]
private theorem step3731 {a} (h : shot23_R5Cnf.Sat a) : (c3731).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 2508) <|
  TrueClauses.cons (inputSat h 2506) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 2917) <|
  TrueClauses.cons (inputSat h 2942) <|
  TrueClauses.cons (inputSat h 3094) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.cons (step3575 h) <|
  TrueClauses.cons (inputSat h 2170) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.nil

private def c3732 : CNF.Clause Nat := [(82, true), (97, false), (93, true), (80, true), (54, true)]
private theorem step3732 {a} (h : shot23_R5Cnf.Sat a) : (c3732).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 2216) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.cons (inputSat h 1874) <|
  TrueClauses.nil

private def c3733 : CNF.Clause Nat := [(97, false), (22, true), (93, true), (53, true), (41, true), (80, true), (54, true)]
private theorem step3733 {a} (h : shot23_R5Cnf.Sat a) : (c3733).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 2508) <|
  TrueClauses.cons (step3732 h) <|
  TrueClauses.cons (inputSat h 1542) <|
  TrueClauses.cons (step3571 h) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 994) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 687) <|
  TrueClauses.cons (inputSat h 930) <|
  TrueClauses.cons (inputSat h 3370) <|
  TrueClauses.nil

private def c3734 : CNF.Clause Nat := [(85, true), (97, true), (99, true), (118, true), (47, true), (54, true)]
private theorem step3734 {a} (h : shot23_R5Cnf.Sat a) : (c3734).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3729 h) <|
  TrueClauses.cons (step3730 h) <|
  TrueClauses.cons (inputSat h 1323) <|
  TrueClauses.cons (inputSat h 1613) <|
  TrueClauses.cons (inputSat h 1638) <|
  TrueClauses.cons (inputSat h 1912) <|
  TrueClauses.cons (inputSat h 1914) <|
  TrueClauses.cons (inputSat h 1924) <|
  TrueClauses.cons (inputSat h 3412) <|
  TrueClauses.cons (inputSat h 3454) <|
  TrueClauses.cons (inputSat h 1676) <|
  TrueClauses.nil

private def c3735 : CNF.Clause Nat := [(85, false), (93, true), (80, true), (54, true)]
private theorem step3735 {a} (h : shot23_R5Cnf.Sat a) : (c3735).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1922) <|
  TrueClauses.cons (inputSat h 2206) <|
  TrueClauses.cons (inputSat h 2249) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (step3571 h) <|
  TrueClauses.cons (inputSat h 1874) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.nil

private def c3736 : CNF.Clause Nat := [(265, true), (217, false)]
private theorem step3736 {a} (h : shot23_R5Cnf.Sat a) : (c3736).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 1911) <|
  TrueClauses.cons (inputSat h 1910) <|
  TrueClauses.cons (inputSat h 1909) <|
  TrueClauses.cons (inputSat h 1908) <|
  TrueClauses.cons (inputSat h 1907) <|
  TrueClauses.cons (inputSat h 1906) <|
  TrueClauses.cons (inputSat h 1904) <|
  TrueClauses.cons (inputSat h 1902) <|
  TrueClauses.cons (inputSat h 1900) <|
  TrueClauses.cons (inputSat h 1898) <|
  TrueClauses.cons (inputSat h 1896) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 2929) <|
  TrueClauses.nil

private def c3737 : CNF.Clause Nat := [(80, true), (79, true), (238, true), (198, true), (176, true), (217, false), (54, true)]
private theorem step3737 {a} (h : shot23_R5Cnf.Sat a) : (c3737).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1899) <|
  TrueClauses.cons (inputSat h 1889) <|
  TrueClauses.cons (inputSat h 1637) <|
  TrueClauses.cons (inputSat h 1898) <|
  TrueClauses.cons (inputSat h 1886) <|
  TrueClauses.cons (inputSat h 1322) <|
  TrueClauses.cons (inputSat h 1888) <|
  TrueClauses.cons (inputSat h 1612) <|
  TrueClauses.cons (inputSat h 1587) <|
  TrueClauses.cons (inputSat h 1297) <|
  TrueClauses.cons (inputSat h 1911) <|
  TrueClauses.cons (inputSat h 1896) <|
  TrueClauses.cons (inputSat h 1910) <|
  TrueClauses.cons (inputSat h 1904) <|
  TrueClauses.cons (inputSat h 1907) <|
  TrueClauses.cons (inputSat h 1906) <|
  TrueClauses.cons (step3736 h) <|
  TrueClauses.cons (inputSat h 2954) <|
  TrueClauses.cons (inputSat h 2798) <|
  TrueClauses.cons (inputSat h 2956) <|
  TrueClauses.cons (inputSat h 3471) <|
  TrueClauses.cons (inputSat h 1682) <|
  TrueClauses.cons (inputSat h 3411) <|
  TrueClauses.cons (inputSat h 47) <|
  TrueClauses.cons (inputSat h 1562) <|
  TrueClauses.cons (inputSat h 2902) <|
  TrueClauses.cons (inputSat h 2927) <|
  TrueClauses.cons (step3547 h) <|
  TrueClauses.cons (inputSat h 686) <|
  TrueClauses.cons (inputSat h 1000) <|
  TrueClauses.cons (inputSat h 904) <|
  TrueClauses.cons (inputSat h 1247) <|
  TrueClauses.cons (inputSat h 1221) <|
  TrueClauses.cons (inputSat h 948) <|
  TrueClauses.cons (inputSat h 974) <|
  TrueClauses.cons (inputSat h 1537) <|
  TrueClauses.cons (inputSat h 661) <|
  TrueClauses.cons (inputSat h 3369) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 99) <|
  TrueClauses.cons (inputSat h 118) <|
  TrueClauses.cons (step3727 h) <|
  TrueClauses.cons (inputSat h 1188) <|
  TrueClauses.cons (inputSat h 1478) <|
  TrueClauses.cons (inputSat h 1797) <|
  TrueClauses.cons (step3735 h) <|
  TrueClauses.cons (step3733 h) <|
  TrueClauses.cons (step3734 h) <|
  TrueClauses.nil

private def c3738 : CNF.Clause Nat := [(79, true), (64, true), (238, true), (198, true), (176, true), (217, false), (54, true)]
private theorem step3738 {a} (h : shot23_R5Cnf.Sat a) : (c3738).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3736 h) <|
  TrueClauses.cons (inputSat h 1904) <|
  TrueClauses.cons (inputSat h 1562) <|
  TrueClauses.cons (inputSat h 2902) <|
  TrueClauses.cons (inputSat h 2927) <|
  TrueClauses.cons (step3547 h) <|
  TrueClauses.cons (inputSat h 41) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3737 h) <|
  TrueClauses.cons (inputSat h 1463) <|
  TrueClauses.cons (inputSat h 1488) <|
  TrueClauses.cons (inputSat h 1764) <|
  TrueClauses.cons (inputSat h 1787) <|
  TrueClauses.cons (inputSat h 2057) <|
  TrueClauses.cons (inputSat h 3400) <|
  TrueClauses.cons (inputSat h 3418) <|
  TrueClauses.cons (inputSat h 1151) <|
  TrueClauses.nil

private def c3739 : CNF.Clause Nat := [(79, false), (54, true)]
private theorem step3739 {a} (h : shot23_R5Cnf.Sat a) : (c3739).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (inputSat h 1486) <|
  TrueClauses.cons (inputSat h 1785) <|
  TrueClauses.cons (inputSat h 2074) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.nil

private def c3740 : CNF.Clause Nat := [(217, false), (54, true)]
private theorem step3740 {a} (h : shot23_R5Cnf.Sat a) : (c3740).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (inputSat h 1511) <|
  TrueClauses.cons (inputSat h 1537) <|
  TrueClauses.cons (inputSat h 1562) <|
  TrueClauses.cons (inputSat h 1808) <|
  TrueClauses.cons (inputSat h 1894) <|
  TrueClauses.cons (inputSat h 1900) <|
  TrueClauses.cons (inputSat h 1902) <|
  TrueClauses.cons (inputSat h 1904) <|
  TrueClauses.cons (inputSat h 1908) <|
  TrueClauses.cons (inputSat h 1909) <|
  TrueClauses.cons (step3736 h) <|
  TrueClauses.cons (inputSat h 2902) <|
  TrueClauses.cons (inputSat h 2927) <|
  TrueClauses.cons (step3547 h) <|
  TrueClauses.cons (inputSat h 686) <|
  TrueClauses.cons (inputSat h 1101) <|
  TrueClauses.cons (inputSat h 1122) <|
  TrueClauses.cons (inputSat h 1181) <|
  TrueClauses.cons (inputSat h 1187) <|
  TrueClauses.cons (inputSat h 1196) <|
  TrueClauses.cons (inputSat h 2673) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.cons (inputSat h 879) <|
  TrueClauses.cons (inputSat h 1177) <|
  TrueClauses.cons (inputSat h 1189) <|
  TrueClauses.cons (step3600 h) <|
  TrueClauses.cons (inputSat h 2066) <|
  TrueClauses.cons (inputSat h 2352) <|
  TrueClauses.cons (inputSat h 3419) <|
  TrueClauses.cons (step3738 h) <|
  TrueClauses.cons (inputSat h 64) <|
  TrueClauses.nil

private def c3741 : CNF.Clause Nat := [(265, false), (217, true)]
private theorem step3741 {a} (h : shot23_R5Cnf.Sat a) : (c3741).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 2204) <|
  TrueClauses.cons (inputSat h 2441) <|
  TrueClauses.cons (inputSat h 2467) <|
  TrueClauses.cons (inputSat h 2492) <|
  TrueClauses.cons (inputSat h 2673) <|
  TrueClauses.cons (inputSat h 2699) <|
  TrueClauses.cons (inputSat h 2724) <|
  TrueClauses.cons (inputSat h 2902) <|
  TrueClauses.cons (inputSat h 2927) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.nil

private def c3742 : CNF.Clause Nat := [(252, true), (243, true), (242, true), (264, true), (254, true), (253, true), (230, true), (240, true), (241, true), (238, true)]
private theorem step3742 {a} (h : shot23_R5Cnf.Sat a) : (c3742).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.cons (inputSat h 2124) <|
  TrueClauses.cons (inputSat h 2388) <|
  TrueClauses.cons (inputSat h 2627) <|
  TrueClauses.cons (inputSat h 2647) <|
  TrueClauses.cons (inputSat h 2859) <|
  TrueClauses.cons (inputSat h 2876) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.nil

private def c3743 : CNF.Clause Nat := [(80, false), (33, true), (84, true), (106, true), (105, true), (64, false), (54, true)]
private theorem step3743 {a} (h : shot23_R5Cnf.Sat a) : (c3743).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1734) <|
  TrueClauses.cons (inputSat h 1449) <|
  TrueClauses.cons (inputSat h 1426) <|
  TrueClauses.cons (inputSat h 1134) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1488) <|
  TrueClauses.cons (inputSat h 2100) <|
  TrueClauses.cons (inputSat h 2108) <|
  TrueClauses.cons (inputSat h 2110) <|
  TrueClauses.cons (inputSat h 3398) <|
  TrueClauses.cons (inputSat h 3464) <|
  TrueClauses.cons (inputSat h 633) <|
  TrueClauses.cons (inputSat h 1145) <|
  TrueClauses.cons (inputSat h 1147) <|
  TrueClauses.cons (inputSat h 1876) <|
  TrueClauses.cons (step3710 h) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 965) <|
  TrueClauses.cons (inputSat h 1259) <|
  TrueClauses.cons (inputSat h 1526) <|
  TrueClauses.cons (inputSat h 3388) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 1298) <|
  TrueClauses.nil

private def c3744 : CNF.Clause Nat := [(243, true), (242, true), (264, true), (254, true), (253, true), (230, true), (241, true), (64, false), (238, true), (198, true), (176, true), (54, true)]
private theorem step3744 {a} (h : shot23_R5Cnf.Sat a) : (c3744).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3683 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1734) <|
  TrueClauses.cons (inputSat h 1449) <|
  TrueClauses.cons (inputSat h 1426) <|
  TrueClauses.cons (inputSat h 1134) <|
  TrueClauses.cons (inputSat h 1111) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3742 h) <|
  TrueClauses.cons (inputSat h 105) <|
  TrueClauses.cons (inputSat h 1803) <|
  TrueClauses.cons (inputSat h 1829) <|
  TrueClauses.cons (inputSat h 1855) <|
  TrueClauses.cons (inputSat h 1881) <|
  TrueClauses.cons (inputSat h 2119) <|
  TrueClauses.cons (inputSat h 2380) <|
  TrueClauses.cons (inputSat h 2619) <|
  TrueClauses.cons (inputSat h 2636) <|
  TrueClauses.cons (step3588 h) <|
  TrueClauses.cons (step3685 h) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.cons (inputSat h 863) <|
  TrueClauses.cons (inputSat h 939) <|
  TrueClauses.cons (inputSat h 964) <|
  TrueClauses.cons (inputSat h 1132) <|
  TrueClauses.cons (inputSat h 1158) <|
  TrueClauses.cons (inputSat h 1183) <|
  TrueClauses.cons (inputSat h 1208) <|
  TrueClauses.cons (inputSat h 1233) <|
  TrueClauses.cons (inputSat h 1471) <|
  TrueClauses.cons (inputSat h 1500) <|
  TrueClauses.cons (inputSat h 1501) <|
  TrueClauses.cons (inputSat h 1502) <|
  TrueClauses.cons (inputSat h 84) <|
  TrueClauses.cons (inputSat h 1304) <|
  TrueClauses.cons (inputSat h 3441) <|
  TrueClauses.cons (inputSat h 3387) <|
  TrueClauses.cons (inputSat h 1117) <|
  TrueClauses.cons (inputSat h 33) <|
  TrueClauses.cons (inputSat h 3379) <|
  TrueClauses.cons (inputSat h 27) <|
  TrueClauses.cons (step3743 h) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.cons (inputSat h 861) <|
  TrueClauses.cons (inputSat h 1155) <|
  TrueClauses.cons (inputSat h 3378) <|
  TrueClauses.nil

private def c3745 : CNF.Clause Nat := [(214, false), (64, false), (198, true), (176, true), (79, true)]
private theorem step3745 {a} (h : shot23_R5Cnf.Sat a) : (c3745).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1734) <|
  TrueClauses.cons (inputSat h 1426) <|
  TrueClauses.cons (inputSat h 1140) <|
  TrueClauses.cons (inputSat h 1166) <|
  TrueClauses.cons (inputSat h 1191) <|
  TrueClauses.cons (inputSat h 1481) <|
  TrueClauses.cons (inputSat h 1506) <|
  TrueClauses.cons (inputSat h 1756) <|
  TrueClauses.cons (inputSat h 1778) <|
  TrueClauses.cons (step3608 h) <|
  TrueClauses.cons (step3593 h) <|
  TrueClauses.nil

private def c3746 : CNF.Clause Nat := [(216, true), (252, true), (242, true), (230, true), (241, true), (215, true), (214, true), (176, true), (217, true)]
private theorem step3746 {a} (h : shot23_R5Cnf.Sat a) : (c3746).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (step3719 h) <|
  TrueClauses.cons (step3720 h) <|
  TrueClauses.cons (step3721 h) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.cons (inputSat h 1237) <|
  TrueClauses.nil

private def c3747 : CNF.Clause Nat := [(252, true), (242, true), (230, true), (241, true), (215, true), (214, true), (78, true), (66, true), (65, true), (52, true), (51, true), (39, true), (176, true), (54, true)]
private theorem step3747 {a} (h : shot23_R5Cnf.Sat a) : (c3747).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3726 h) <|
  TrueClauses.cons (step3720 h) <|
  TrueClauses.cons (step3719 h) <|
  TrueClauses.cons (step3746 h) <|
  TrueClauses.cons (inputSat h 921) <|
  TrueClauses.cons (inputSat h 947) <|
  TrueClauses.cons (inputSat h 1194) <|
  TrueClauses.cons (inputSat h 1220) <|
  TrueClauses.cons (inputSat h 1245) <|
  TrueClauses.cons (inputSat h 1484) <|
  TrueClauses.cons (inputSat h 1781) <|
  TrueClauses.cons (inputSat h 1863) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.cons (inputSat h 40) <|
  TrueClauses.cons (inputSat h 92) <|
  TrueClauses.cons (inputSat h 3398) <|
  TrueClauses.cons (inputSat h 3440) <|
  TrueClauses.cons (inputSat h 1488) <|
  TrueClauses.nil

private def c3748 : CNF.Clause Nat := [(242, true), (230, true), (241, true), (64, false), (238, true), (198, true), (176, true), (54, true)]
private theorem step3748 {a} (h : shot23_R5Cnf.Sat a) : (c3748).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3745 h) <|
  TrueClauses.cons (step3724 h) <|
  TrueClauses.cons (inputSat h 1741) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1734) <|
  TrueClauses.cons (inputSat h 1449) <|
  TrueClauses.cons (inputSat h 1426) <|
  TrueClauses.cons (inputSat h 1134) <|
  TrueClauses.cons (step3747 h) <|
  TrueClauses.cons (inputSat h 2478) <|
  TrueClauses.cons (inputSat h 2660) <|
  TrueClauses.cons (inputSat h 2662) <|
  TrueClauses.cons (inputSat h 2672) <|
  TrueClauses.cons (step3744 h) <|
  TrueClauses.nil

private def c3749 : CNF.Clause Nat := [(80, false), (114, true), (95, true)]
private theorem step3749 {a} (h : shot23_R5Cnf.Sat a) : (c3749).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 2100) <|
  TrueClauses.cons (inputSat h 2106) <|
  TrueClauses.cons (inputSat h 2108) <|
  TrueClauses.cons (inputSat h 2110) <|
  TrueClauses.cons (inputSat h 2114) <|
  TrueClauses.cons (inputSat h 2116) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (inputSat h 3464) <|
  TrueClauses.cons (inputSat h 3478) <|
  TrueClauses.cons (inputSat h 2692) <|
  TrueClauses.nil

private def c3750 : CNF.Clause Nat := [(230, true), (241, true), (64, false), (238, true), (198, true), (176, true), (54, true)]
private theorem step3750 {a} (h : shot23_R5Cnf.Sat a) : (c3750).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3745 h) <|
  TrueClauses.cons (step3724 h) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1734) <|
  TrueClauses.cons (inputSat h 1449) <|
  TrueClauses.cons (inputSat h 1426) <|
  TrueClauses.cons (inputSat h 1111) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3748 h) <|
  TrueClauses.cons (inputSat h 95) <|
  TrueClauses.cons (inputSat h 1523) <|
  TrueClauses.cons (inputSat h 1877) <|
  TrueClauses.cons (inputSat h 2112) <|
  TrueClauses.cons (inputSat h 2372) <|
  TrueClauses.cons (inputSat h 2451) <|
  TrueClauses.cons (inputSat h 2453) <|
  TrueClauses.cons (inputSat h 2461) <|
  TrueClauses.cons (step3721 h) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.cons (inputSat h 43) <|
  TrueClauses.cons (inputSat h 1139) <|
  TrueClauses.cons (inputSat h 1801) <|
  TrueClauses.cons (step3582 h) <|
  TrueClauses.cons (inputSat h 114) <|
  TrueClauses.cons (step3749 h) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.cons (inputSat h 911) <|
  TrueClauses.cons (inputSat h 1180) <|
  TrueClauses.cons (inputSat h 1205) <|
  TrueClauses.cons (inputSat h 1472) <|
  TrueClauses.cons (step3607 h) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.cons (inputSat h 629) <|
  TrueClauses.nil

private def c3751 : CNF.Clause Nat := [(200, true), (227, true), (216, true), (203, true), (202, true), (201, true), (190, true), (189, true), (240, true), (241, true), (215, true), (214, true)]
private theorem step3751 {a} (h : shot23_R5Cnf.Sat a) : (c3751).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.cons (inputSat h 1189) <|
  TrueClauses.nil

private def c3752 : CNF.Clause Nat := [(241, true), (64, false), (238, true), (198, true), (176, true), (54, true)]
private theorem step3752 {a} (h : shot23_R5Cnf.Sat a) : (c3752).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3745 h) <|
  TrueClauses.cons (step3724 h) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1426) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3741 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (step3750 h) <|
  TrueClauses.cons (inputSat h 1225) <|
  TrueClauses.cons (inputSat h 1251) <|
  TrueClauses.cons (inputSat h 1519) <|
  TrueClauses.cons (inputSat h 1545) <|
  TrueClauses.cons (inputSat h 1570) <|
  TrueClauses.cons (inputSat h 1869) <|
  TrueClauses.cons (inputSat h 2102) <|
  TrueClauses.cons (inputSat h 2188) <|
  TrueClauses.cons (inputSat h 2190) <|
  TrueClauses.cons (inputSat h 2194) <|
  TrueClauses.cons (inputSat h 2196) <|
  TrueClauses.cons (inputSat h 2198) <|
  TrueClauses.cons (inputSat h 2200) <|
  TrueClauses.cons (inputSat h 2202) <|
  TrueClauses.cons (inputSat h 2203) <|
  TrueClauses.cons (step3751 h) <|
  TrueClauses.cons (inputSat h 53) <|
  TrueClauses.cons (inputSat h 1479) <|
  TrueClauses.cons (inputSat h 1494) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (inputSat h 2106) <|
  TrueClauses.cons (inputSat h 2108) <|
  TrueClauses.cons (inputSat h 2114) <|
  TrueClauses.cons (inputSat h 2116) <|
  TrueClauses.cons (inputSat h 2118) <|
  TrueClauses.cons (step3576 h) <|
  TrueClauses.cons (inputSat h 2655) <|
  TrueClauses.cons (inputSat h 2609) <|
  TrueClauses.cons (inputSat h 3483) <|
  TrueClauses.cons (step3749 h) <|
  TrueClauses.cons (inputSat h 3478) <|
  TrueClauses.cons (inputSat h 127) <|
  TrueClauses.cons (inputSat h 2454) <|
  TrueClauses.cons (inputSat h 2456) <|
  TrueClauses.cons (inputSat h 2462) <|
  TrueClauses.cons (inputSat h 2464) <|
  TrueClauses.cons (inputSat h 2466) <|
  TrueClauses.cons (inputSat h 2886) <|
  TrueClauses.cons (inputSat h 3498) <|
  TrueClauses.nil

private def c3753 : CNF.Clause Nat := [(53, true), (42, true), (71, true), (66, true), (65, true), (52, true), (51, true), (39, true), (54, true)]
private theorem step3753 {a} (h : shot23_R5Cnf.Sat a) : (c3753).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.cons (inputSat h 3398) <|
  TrueClauses.cons (step3576 h) <|
  TrueClauses.cons (inputSat h 1145) <|
  TrueClauses.cons (inputSat h 2609) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (step3749 h) <|
  TrueClauses.cons (inputSat h 1526) <|
  TrueClauses.cons (inputSat h 1534) <|
  TrueClauses.cons (inputSat h 2212) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.nil

private def c3754 : CNF.Clause Nat := [(64, false), (238, true), (198, true), (176, true), (54, true)]
private theorem step3754 {a} (h : shot23_R5Cnf.Sat a) : (c3754).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3726 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1111) <|
  TrueClauses.cons (inputSat h 1134) <|
  TrueClauses.cons (inputSat h 1426) <|
  TrueClauses.cons (inputSat h 1449) <|
  TrueClauses.cons (inputSat h 1734) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1741) <|
  TrueClauses.cons (step3745 h) <|
  TrueClauses.cons (step3724 h) <|
  TrueClauses.cons (step3752 h) <|
  TrueClauses.cons (inputSat h 94) <|
  TrueClauses.cons (inputSat h 1496) <|
  TrueClauses.cons (inputSat h 1522) <|
  TrueClauses.cons (inputSat h 1548) <|
  TrueClauses.cons (inputSat h 1799) <|
  TrueClauses.cons (inputSat h 1875) <|
  TrueClauses.cons (inputSat h 2111) <|
  TrueClauses.cons (inputSat h 2186) <|
  TrueClauses.cons (inputSat h 2211) <|
  TrueClauses.cons (inputSat h 2371) <|
  TrueClauses.cons (inputSat h 2393) <|
  TrueClauses.cons (inputSat h 2420) <|
  TrueClauses.cons (inputSat h 2422) <|
  TrueClauses.cons (inputSat h 2423) <|
  TrueClauses.cons (inputSat h 2432) <|
  TrueClauses.cons (inputSat h 2433) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 3449) <|
  TrueClauses.cons (inputSat h 1162) <|
  TrueClauses.cons (inputSat h 1187) <|
  TrueClauses.cons (inputSat h 71) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (step3753 h) <|
  TrueClauses.cons (inputSat h 911) <|
  TrueClauses.cons (inputSat h 1180) <|
  TrueClauses.cons (inputSat h 1472) <|
  TrueClauses.cons (inputSat h 1488) <|
  TrueClauses.cons (step3607 h) <|
  TrueClauses.cons (inputSat h 3440) <|
  TrueClauses.cons (inputSat h 629) <|
  TrueClauses.cons (inputSat h 2368) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 1244) <|
  TrueClauses.cons (inputSat h 2154) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.nil

private def c3755 : CNF.Clause Nat := [(189, false), (149, true), (160, true), (178, true)]
private theorem step3755 {a} (h : shot23_R5Cnf.Sat a) : (c3755).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 418) <|
  TrueClauses.cons (inputSat h 444) <|
  TrueClauses.cons (inputSat h 470) <|
  TrueClauses.cons (inputSat h 663) <|
  TrueClauses.cons (inputSat h 688) <|
  TrueClauses.cons (inputSat h 713) <|
  TrueClauses.cons (inputSat h 956) <|
  TrueClauses.cons (inputSat h 981) <|
  TrueClauses.cons (inputSat h 1200) <|
  TrueClauses.cons (inputSat h 3355) <|
  TrueClauses.cons (inputSat h 245) <|
  TrueClauses.cons (inputSat h 271) <|
  TrueClauses.cons (inputSat h 3341) <|
  TrueClauses.nil

private def c3756 : CNF.Clause Nat := [(170, false), (179, true), (180, true), (190, true), (189, true), (192, true), (178, true), (216, true), (217, true)]
private theorem step3756 {a} (h : shot23_R5Cnf.Sat a) : (c3756).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 736) <|
  TrueClauses.cons (inputSat h 746) <|
  TrueClauses.cons (inputSat h 748) <|
  TrueClauses.cons (inputSat h 749) <|
  TrueClauses.cons (inputSat h 750) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.cons (inputSat h 3387) <|
  TrueClauses.cons (inputSat h 1538) <|
  TrueClauses.nil

private def c3757 : CNF.Clause Nat := [(218, false), (179, true), (180, true), (190, true), (189, true), (192, true), (178, true), (216, true), (217, true)]
private theorem step3757 {a} (h : shot23_R5Cnf.Sat a) : (c3757).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 1538) <|
  TrueClauses.cons (inputSat h 1564) <|
  TrueClauses.cons (inputSat h 1589) <|
  TrueClauses.cons (inputSat h 3387) <|
  TrueClauses.nil

private def c3758 : CNF.Clause Nat := [(203, true), (202, true), (167, true), (169, true), (168, true), (179, true), (180, true), (190, true), (189, true), (192, true), (178, true), (216, true), (200, true), (217, true)]
private theorem step3758 {a} (h : shot23_R5Cnf.Sat a) : (c3758).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3387) <|
  TrueClauses.cons (inputSat h 3369) <|
  TrueClauses.cons (inputSat h 1501) <|
  TrueClauses.cons (inputSat h 1583) <|
  TrueClauses.cons (inputSat h 904) <|
  TrueClauses.cons (inputSat h 919) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.nil

private def c3759 : CNF.Clause Nat := [(202, true), (167, true), (169, true), (168, true), (179, true), (180, true), (190, true), (189, true), (192, true), (178, true), (216, true), (200, true), (176, true), (217, true)]
private theorem step3759 {a} (h : shot23_R5Cnf.Sat a) : (c3759).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3758 h) <|
  TrueClauses.cons (inputSat h 917) <|
  TrueClauses.cons (inputSat h 1186) <|
  TrueClauses.cons (inputSat h 1500) <|
  TrueClauses.cons (inputSat h 1556) <|
  TrueClauses.cons (inputSat h 1558) <|
  TrueClauses.cons (inputSat h 3383) <|
  TrueClauses.cons (step3596 h) <|
  TrueClauses.nil

private def c3760 : CNF.Clause Nat := [(202, false), (240, true), (217, true)]
private theorem step3760 {a} (h : shot23_R5Cnf.Sat a) : (c3760).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1498) <|
  TrueClauses.cons (inputSat h 1531) <|
  TrueClauses.cons (inputSat h 1533) <|
  TrueClauses.cons (inputSat h 1545) <|
  TrueClauses.cons (inputSat h 1548) <|
  TrueClauses.cons (step3719 h) <|
  TrueClauses.cons (step3588 h) <|
  TrueClauses.nil

private def c3761 : CNF.Clause Nat := [(31, false), (85, true), (106, true), (54, true)]
private theorem step3761 {a} (h : shot23_R5Cnf.Sat a) : (c3761).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (inputSat h 930) <|
  TrueClauses.cons (inputSat h 932) <|
  TrueClauses.cons (inputSat h 940) <|
  TrueClauses.cons (step3678 h) <|
  TrueClauses.nil

private def c3762 : CNF.Clause Nat := [(43, false), (31, true), (12, true), (54, true)]
private theorem step3762 {a} (h : shot23_R5Cnf.Sat a) : (c3762).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (inputSat h 664) <|
  TrueClauses.cons (inputSat h 689) <|
  TrueClauses.cons (inputSat h 714) <|
  TrueClauses.cons (inputSat h 957) <|
  TrueClauses.cons (step3710 h) <|
  TrueClauses.cons (inputSat h 3354) <|
  TrueClauses.cons (inputSat h 426) <|
  TrueClauses.nil

private def c3763 : CNF.Clause Nat := [(57, false), (85, true), (86, true), (35, true)]
private theorem step3763 {a} (h : shot23_R5Cnf.Sat a) : (c3763).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1019) <|
  TrueClauses.cons (inputSat h 1288) <|
  TrueClauses.cons (inputSat h 1313) <|
  TrueClauses.cons (inputSat h 1578) <|
  TrueClauses.cons (inputSat h 1580) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 1590) <|
  TrueClauses.cons (inputSat h 3392) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 1351) <|
  TrueClauses.nil

private def c3764 : CNF.Clause Nat := [(233, false), (182, true), (204, true), (217, true)]
private theorem step3764 {a} (h : shot23_R5Cnf.Sat a) : (c3764).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 1306) <|
  TrueClauses.cons (inputSat h 1332) <|
  TrueClauses.cons (inputSat h 1357) <|
  TrueClauses.cons (inputSat h 1626) <|
  TrueClauses.cons (inputSat h 1651) <|
  TrueClauses.cons (inputSat h 1925) <|
  TrueClauses.cons (inputSat h 1950) <|
  TrueClauses.cons (inputSat h 2209) <|
  TrueClauses.cons (inputSat h 2234) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (inputSat h 993) <|
  TrueClauses.cons (inputSat h 1018) <|
  TrueClauses.cons (inputSat h 3391) <|
  TrueClauses.nil

private def c3765 : CNF.Clause Nat := [(203, false), (192, true), (180, true), (182, true), (169, true), (204, true)]
private theorem step3765 {a} (h : shot23_R5Cnf.Sat a) : (c3765).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 748) <|
  TrueClauses.cons (inputSat h 968) <|
  TrueClauses.cons (inputSat h 1018) <|
  TrueClauses.cons (inputSat h 1312) <|
  TrueClauses.cons (inputSat h 1554) <|
  TrueClauses.cons (inputSat h 1555) <|
  TrueClauses.cons (inputSat h 1564) <|
  TrueClauses.cons (inputSat h 1565) <|
  TrueClauses.cons (inputSat h 3373) <|
  TrueClauses.cons (inputSat h 3391) <|
  TrueClauses.cons (inputSat h 772) <|
  TrueClauses.nil

private def c3766 : CNF.Clause Nat := [(194, false), (193, true), (205, true), (218, true), (203, true), (192, true), (258, true), (204, true), (217, true)]
private theorem step3766 {a} (h : shot23_R5Cnf.Sat a) : (c3766).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 1342) <|
  TrueClauses.cons (inputSat h 1350) <|
  TrueClauses.cons (inputSat h 1354) <|
  TrueClauses.cons (inputSat h 1356) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (step3700 h) <|
  TrueClauses.nil

private def c3767 : CNF.Clause Nat := [(202, false), (217, true)]
private theorem step3767 {a} (h : shot23_R5Cnf.Sat a) : (c3767).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1547) <|
  TrueClauses.cons (step3760 h) <|
  TrueClauses.nil

private def c3768 : CNF.Clause Nat := [(219, true), (206, true), (193, true), (205, true), (218, true), (192, true), (180, true), (57, false)]
private theorem step3768 {a} (h : shot23_R5Cnf.Sat a) : (c3768).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (inputSat h 1590) <|
  TrueClauses.cons (inputSat h 1580) <|
  TrueClauses.cons (inputSat h 1578) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 1976) <|
  TrueClauses.cons (inputSat h 2512) <|
  TrueClauses.cons (inputSat h 2502) <|
  TrueClauses.cons (inputSat h 2500) <|
  TrueClauses.cons (inputSat h 1986) <|
  TrueClauses.cons (inputSat h 3474) <|
  TrueClauses.cons (inputSat h 111) <|
  TrueClauses.cons (inputSat h 1288) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 1019) <|
  TrueClauses.cons (inputSat h 994) <|
  TrueClauses.cons (step3763 h) <|
  TrueClauses.cons (inputSat h 737) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 35) <|
  TrueClauses.cons (step3765 h) <|
  TrueClauses.cons (step3766 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (step3764 h) <|
  TrueClauses.cons (inputSat h 73) <|
  TrueClauses.cons (inputSat h 3391) <|
  TrueClauses.cons (inputSat h 3411) <|
  TrueClauses.cons (inputSat h 1025) <|
  TrueClauses.nil

private def c3769 : CNF.Clause Nat := [(190, false), (57, false)]
private theorem step3769 {a} (h : shot23_R5Cnf.Sat a) : (c3769).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2100) <|
  TrueClauses.cons (inputSat h 1816) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 1526) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 1205) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.cons (inputSat h 66) <|
  TrueClauses.cons (inputSat h 1288) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 1019) <|
  TrueClauses.cons (inputSat h 994) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (step3763 h) <|
  TrueClauses.cons (inputSat h 737) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 432) <|
  TrueClauses.cons (step3674 h) <|
  TrueClauses.cons (inputSat h 28) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 639) <|
  TrueClauses.cons (inputSat h 665) <|
  TrueClauses.cons (inputSat h 882) <|
  TrueClauses.cons (inputSat h 908) <|
  TrueClauses.cons (inputSat h 933) <|
  TrueClauses.cons (inputSat h 1149) <|
  TrueClauses.cons (inputSat h 1175) <|
  TrueClauses.cons (inputSat h 1231) <|
  TrueClauses.cons (inputSat h 1233) <|
  TrueClauses.cons (inputSat h 1241) <|
  TrueClauses.cons (inputSat h 3365) <|
  TrueClauses.cons (inputSat h 3381) <|
  TrueClauses.cons (inputSat h 607) <|
  TrueClauses.nil

private def c3770 : CNF.Clause Nat := [(216, true), (231, true), (205, true), (218, true), (203, true), (192, true), (57, false)]
private theorem step3770 {a} (h : shot23_R5Cnf.Sat a) : (c3770).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3769 h) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (inputSat h 2168) <|
  TrueClauses.cons (inputSat h 2160) <|
  TrueClauses.cons (inputSat h 2158) <|
  TrueClauses.cons (inputSat h 2170) <|
  TrueClauses.cons (inputSat h 2508) <|
  TrueClauses.cons (inputSat h 2506) <|
  TrueClauses.cons (inputSat h 2516) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.cons (inputSat h 2877) <|
  TrueClauses.cons (inputSat h 2899) <|
  TrueClauses.cons (inputSat h 3480) <|
  TrueClauses.cons (inputSat h 104) <|
  TrueClauses.cons (inputSat h 2100) <|
  TrueClauses.cons (inputSat h 1816) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 1526) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 1205) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.cons (inputSat h 66) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 1519) <|
  TrueClauses.cons (inputSat h 1818) <|
  TrueClauses.cons (inputSat h 1844) <|
  TrueClauses.cons (inputSat h 2102) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 2186) <|
  TrueClauses.cons (inputSat h 2194) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.cons (step3751 h) <|
  TrueClauses.cons (inputSat h 1494) <|
  TrueClauses.nil

private def c3771 : CNF.Clause Nat := [(231, true), (205, true), (218, true), (203, true), (192, true), (57, false)]
private theorem step3771 {a} (h : shot23_R5Cnf.Sat a) : (c3771).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 2508) <|
  TrueClauses.cons (inputSat h 2506) <|
  TrueClauses.cons (inputSat h 2516) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 2170) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.cons (inputSat h 117) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3741 h) <|
  TrueClauses.cons (inputSat h 97) <|
  TrueClauses.cons (step3770 h) <|
  TrueClauses.cons (inputSat h 1869) <|
  TrueClauses.cons (inputSat h 1875) <|
  TrueClauses.cons (inputSat h 1877) <|
  TrueClauses.cons (inputSat h 1879) <|
  TrueClauses.cons (inputSat h 1882) <|
  TrueClauses.cons (inputSat h 1883) <|
  TrueClauses.cons (inputSat h 1884) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.nil

private def c3772 : CNF.Clause Nat := [(205, true), (218, true), (192, true), (180, true), (57, false)]
private theorem step3772 {a} (h : shot23_R5Cnf.Sat a) : (c3772).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (inputSat h 1288) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 1019) <|
  TrueClauses.cons (inputSat h 994) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (step3763 h) <|
  TrueClauses.cons (inputSat h 737) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 35) <|
  TrueClauses.cons (step3765 h) <|
  TrueClauses.cons (step3771 h) <|
  TrueClauses.cons (inputSat h 1330) <|
  TrueClauses.cons (inputSat h 1647) <|
  TrueClauses.cons (inputSat h 1946) <|
  TrueClauses.cons (step3768 h) <|
  TrueClauses.nil

private def c3773 : CNF.Clause Nat := [(179, true), (216, true), (180, true), (190, true), (204, true), (217, true), (203, true), (192, true), (189, true), (202, true)]
private theorem step3773 {a} (h : shot23_R5Cnf.Sat a) : (c3773).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3387) <|
  TrueClauses.cons (inputSat h 929) <|
  TrueClauses.cons (inputSat h 937) <|
  TrueClauses.cons (inputSat h 939) <|
  TrueClauses.cons (inputSat h 945) <|
  TrueClauses.cons (inputSat h 946) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.nil

private def c3774 : CNF.Clause Nat := [(205, false), (192, true), (180, true), (57, false)]
private theorem step3774 {a} (h : shot23_R5Cnf.Sat a) : (c3774).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (inputSat h 1288) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 1019) <|
  TrueClauses.cons (inputSat h 994) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (step3763 h) <|
  TrueClauses.cons (inputSat h 737) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 35) <|
  TrueClauses.cons (step3765 h) <|
  TrueClauses.cons (step3769 h) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 1526) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 971) <|
  TrueClauses.cons (inputSat h 1610) <|
  TrueClauses.cons (step3773 h) <|
  TrueClauses.nil

private def c3775 : CNF.Clause Nat := [(192, true), (180, true), (57, false)]
private theorem step3775 {a} (h : shot23_R5Cnf.Sat a) : (c3775).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3769 h) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 1526) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 1288) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 1019) <|
  TrueClauses.cons (inputSat h 994) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (step3763 h) <|
  TrueClauses.cons (inputSat h 737) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 35) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (step3765 h) <|
  TrueClauses.cons (step3774 h) <|
  TrueClauses.cons (step3772 h) <|
  TrueClauses.cons (inputSat h 975) <|
  TrueClauses.cons (inputSat h 1861) <|
  TrueClauses.cons (step3773 h) <|
  TrueClauses.nil

private def c3776 : CNF.Clause Nat := [(192, false), (57, false)]
private theorem step3776 {a} (h : shot23_R5Cnf.Sat a) : (c3776).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (step3763 h) <|
  TrueClauses.cons (inputSat h 35) <|
  TrueClauses.cons (inputSat h 57) <|
  TrueClauses.cons (step3764 h) <|
  TrueClauses.cons (inputSat h 1590) <|
  TrueClauses.cons (inputSat h 1580) <|
  TrueClauses.cons (inputSat h 1578) <|
  TrueClauses.cons (inputSat h 3432) <|
  TrueClauses.cons (inputSat h 73) <|
  TrueClauses.cons (inputSat h 97) <|
  TrueClauses.cons (inputSat h 1287) <|
  TrueClauses.cons (inputSat h 1291) <|
  TrueClauses.cons (inputSat h 1293) <|
  TrueClauses.cons (inputSat h 1295) <|
  TrueClauses.cons (inputSat h 1299) <|
  TrueClauses.cons (inputSat h 1301) <|
  TrueClauses.cons (inputSat h 1303) <|
  TrueClauses.cons (inputSat h 1304) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 3429) <|
  TrueClauses.cons (inputSat h 2476) <|
  TrueClauses.nil

private def c3777 : CNF.Clause Nat := [(57, false)]
private theorem step3777 {a} (h : shot23_R5Cnf.Sat a) : (c3777).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 969) <|
  TrueClauses.cons (inputSat h 994) <|
  TrueClauses.cons (inputSat h 1019) <|
  TrueClauses.cons (inputSat h 1238) <|
  TrueClauses.cons (inputSat h 1263) <|
  TrueClauses.cons (inputSat h 1288) <|
  TrueClauses.cons (inputSat h 1526) <|
  TrueClauses.cons (inputSat h 1584) <|
  TrueClauses.cons (inputSat h 1586) <|
  TrueClauses.cons (inputSat h 1588) <|
  TrueClauses.cons (inputSat h 1594) <|
  TrueClauses.cons (inputSat h 1596) <|
  TrueClauses.cons (inputSat h 1598) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.cons (inputSat h 2266) <|
  TrueClauses.cons (inputSat h 2448) <|
  TrueClauses.cons (step3763 h) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.cons (inputSat h 737) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (inputSat h 1841) <|
  TrueClauses.cons (inputSat h 2170) <|
  TrueClauses.cons (inputSat h 3372) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.cons (step3761 h) <|
  TrueClauses.cons (inputSat h 22) <|
  TrueClauses.cons (inputSat h 432) <|
  TrueClauses.cons (inputSat h 646) <|
  TrueClauses.cons (inputSat h 671) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 637) <|
  TrueClauses.cons (inputSat h 905) <|
  TrueClauses.cons (inputSat h 3352) <|
  TrueClauses.cons (inputSat h 10) <|
  TrueClauses.cons (step3769 h) <|
  TrueClauses.cons (step3776 h) <|
  TrueClauses.cons (step3775 h) <|
  TrueClauses.cons (inputSat h 249) <|
  TrueClauses.cons (inputSat h 275) <|
  TrueClauses.cons (inputSat h 442) <|
  TrueClauses.cons (inputSat h 468) <|
  TrueClauses.cons (inputSat h 493) <|
  TrueClauses.cons (inputSat h 658) <|
  TrueClauses.cons (inputSat h 684) <|
  TrueClauses.cons (inputSat h 899) <|
  TrueClauses.cons (inputSat h 925) <|
  TrueClauses.cons (inputSat h 950) <|
  TrueClauses.cons (inputSat h 3341) <|
  TrueClauses.cons (inputSat h 3353) <|
  TrueClauses.cons (inputSat h 213) <|
  TrueClauses.nil

private def c3778 : CNF.Clause Nat := [(44, false), (54, true)]
private theorem step3778 {a} (h : shot23_R5Cnf.Sat a) : (c3778).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1201) <|
  TrueClauses.cons (inputSat h 1226) <|
  TrueClauses.cons (inputSat h 1259) <|
  TrueClauses.cons (inputSat h 1269) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.nil

private def c3779 : CNF.Clause Nat := [(85, false), (111, true), (60, true)]
private theorem step3779 {a} (h : shot23_R5Cnf.Sat a) : (c3779).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1648) <|
  TrueClauses.cons (inputSat h 1947) <|
  TrueClauses.cons (inputSat h 1972) <|
  TrueClauses.cons (inputSat h 2233) <|
  TrueClauses.cons (inputSat h 2235) <|
  TrueClauses.cons (inputSat h 2243) <|
  TrueClauses.cons (inputSat h 2245) <|
  TrueClauses.cons (inputSat h 2253) <|
  TrueClauses.cons (inputSat h 3434) <|
  TrueClauses.cons (inputSat h 3474) <|
  TrueClauses.cons (inputSat h 2009) <|
  TrueClauses.nil

private def c3780 : CNF.Clause Nat := [(71, false), (44, true), (60, true), (33, true)]
private theorem step3780 {a} (h : shot23_R5Cnf.Sat a) : (c3780).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 1298) <|
  TrueClauses.cons (inputSat h 1323) <|
  TrueClauses.cons (inputSat h 1613) <|
  TrueClauses.cons (inputSat h 1638) <|
  TrueClauses.cons (inputSat h 1912) <|
  TrueClauses.cons (inputSat h 1914) <|
  TrueClauses.cons (inputSat h 3390) <|
  TrueClauses.cons (inputSat h 3412) <|
  TrueClauses.cons (inputSat h 1015) <|
  TrueClauses.nil

private def c3781 : CNF.Clause Nat := [(180, false), (203, true), (192, true)]
private theorem step3781 {a} (h : shot23_R5Cnf.Sat a) : (c3781).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 33) <|
  TrueClauses.cons (inputSat h 979) <|
  TrueClauses.cons (inputSat h 981) <|
  TrueClauses.cons (inputSat h 983) <|
  TrueClauses.cons (inputSat h 989) <|
  TrueClauses.cons (inputSat h 990) <|
  TrueClauses.cons (inputSat h 991) <|
  TrueClauses.cons (inputSat h 995) <|
  TrueClauses.cons (inputSat h 997) <|
  TrueClauses.cons (inputSat h 998) <|
  TrueClauses.cons (inputSat h 999) <|
  TrueClauses.cons (inputSat h 1000) <|
  TrueClauses.cons (inputSat h 1001) <|
  TrueClauses.cons (inputSat h 1002) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (step3764 h) <|
  TrueClauses.cons (inputSat h 84) <|
  TrueClauses.cons (inputSat h 1845) <|
  TrueClauses.cons (inputSat h 1971) <|
  TrueClauses.cons (inputSat h 2180) <|
  TrueClauses.cons (inputSat h 2211) <|
  TrueClauses.cons (inputSat h 2213) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.cons (inputSat h 3411) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (inputSat h 54) <|
  TrueClauses.cons (inputSat h 1506) <|
  TrueClauses.cons (step3720 h) <|
  TrueClauses.cons (inputSat h 60) <|
  TrueClauses.cons (inputSat h 1669) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3685 h) <|
  TrueClauses.cons (step3700 h) <|
  TrueClauses.cons (inputSat h 111) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3779 h) <|
  TrueClauses.cons (step3780 h) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 1219) <|
  TrueClauses.cons (inputSat h 1244) <|
  TrueClauses.cons (inputSat h 1534) <|
  TrueClauses.cons (step3678 h) <|
  TrueClauses.nil

private def c3782 : CNF.Clause Nat := [(207, false), (180, true), (192, true)]
private theorem step3782 {a} (h : shot23_R5Cnf.Sat a) : (c3782).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 1025) <|
  TrueClauses.cons (inputSat h 1050) <|
  TrueClauses.cons (inputSat h 1320) <|
  TrueClauses.cons (inputSat h 1344) <|
  TrueClauses.cons (inputSat h 1582) <|
  TrueClauses.cons (inputSat h 1608) <|
  TrueClauses.cons (inputSat h 1633) <|
  TrueClauses.cons (inputSat h 1663) <|
  TrueClauses.cons (inputSat h 1665) <|
  TrueClauses.cons (inputSat h 3391) <|
  TrueClauses.nil

private def c3783 : CNF.Clause Nat := [(193, true), (233, true), (219, true), (206, true), (205, true), (218, true), (204, true), (217, true), (203, true), (192, true)]
private theorem step3783 {a} (h : shot23_R5Cnf.Sat a) : (c3783).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (step3782 h) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.cons (inputSat h 1971) <|
  TrueClauses.cons (inputSat h 2210) <|
  TrueClauses.cons (inputSat h 2219) <|
  TrueClauses.cons (inputSat h 2220) <|
  TrueClauses.cons (inputSat h 3411) <|
  TrueClauses.cons (inputSat h 3433) <|
  TrueClauses.cons (inputSat h 1354) <|
  TrueClauses.nil

private def c3784 : CNF.Clause Nat := [(245, true), (234, true), (231, true), (221, true), (220, true), (233, true), (219, true), (206, true), (205, true), (218, true), (204, true), (217, true), (207, true)]
private theorem step3784 {a} (h : shot23_R5Cnf.Sat a) : (c3784).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 3431) <|
  TrueClauses.cons (inputSat h 3433) <|
  TrueClauses.cons (inputSat h 2503) <|
  TrueClauses.nil

private def c3785 : CNF.Clause Nat := [(33, true), (60, true), (21, true), (69, true), (54, true)]
private theorem step3785 {a} (h : shot23_R5Cnf.Sat a) : (c3785).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (step3780 h) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 1621) <|
  TrueClauses.cons (inputSat h 2154) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.cons (inputSat h 3426) <|
  TrueClauses.cons (inputSat h 718) <|
  TrueClauses.cons (inputSat h 961) <|
  TrueClauses.cons (inputSat h 1228) <|
  TrueClauses.cons (inputSat h 940) <|
  TrueClauses.cons (inputSat h 3370) <|
  TrueClauses.nil

private def c3786 : CNF.Clause Nat := [(33, false), (40, true), (21, true), (69, true), (54, true)]
private theorem step3786 {a} (h : shot23_R5Cnf.Sat a) : (c3786).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (inputSat h 924) <|
  TrueClauses.cons (inputSat h 949) <|
  TrueClauses.cons (inputSat h 982) <|
  TrueClauses.cons (inputSat h 3406) <|
  TrueClauses.cons (inputSat h 915) <|
  TrueClauses.cons (inputSat h 1184) <|
  TrueClauses.cons (inputSat h 1209) <|
  TrueClauses.cons (inputSat h 1472) <|
  TrueClauses.cons (inputSat h 3368) <|
  TrueClauses.cons (inputSat h 3382) <|
  TrueClauses.cons (inputSat h 650) <|
  TrueClauses.nil

private def c3787 : CNF.Clause Nat := [(55, false), (33, true), (21, true), (44, true)]
private theorem step3787 {a} (h : shot23_R5Cnf.Sat a) : (c3787).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 940) <|
  TrueClauses.cons (inputSat h 965) <|
  TrueClauses.cons (inputSat h 1234) <|
  TrueClauses.cons (inputSat h 3388) <|
  TrueClauses.cons (inputSat h 3370) <|
  TrueClauses.cons (inputSat h 718) <|
  TrueClauses.nil

private def c3788 : CNF.Clause Nat := [(233, true), (219, true), (206, true), (205, true), (218, true), (204, true), (54, true), (203, true), (192, true)]
private theorem step3788 {a} (h : shot23_R5Cnf.Sat a) : (c3788).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (step3782 h) <|
  TrueClauses.cons (step3783 h) <|
  TrueClauses.cons (inputSat h 720) <|
  TrueClauses.cons (inputSat h 746) <|
  TrueClauses.cons (inputSat h 963) <|
  TrueClauses.cons (inputSat h 1014) <|
  TrueClauses.cons (inputSat h 1230) <|
  TrueClauses.cons (inputSat h 1328) <|
  TrueClauses.cons (inputSat h 1329) <|
  TrueClauses.cons (inputSat h 1330) <|
  TrueClauses.cons (inputSat h 1333) <|
  TrueClauses.cons (step3784 h) <|
  TrueClauses.cons (inputSat h 2193) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 69) <|
  TrueClauses.cons (inputSat h 947) <|
  TrueClauses.cons (inputSat h 1194) <|
  TrueClauses.cons (inputSat h 1220) <|
  TrueClauses.cons (inputSat h 1484) <|
  TrueClauses.cons (inputSat h 1510) <|
  TrueClauses.cons (inputSat h 1781) <|
  TrueClauses.cons (inputSat h 1807) <|
  TrueClauses.cons (inputSat h 1832) <|
  TrueClauses.cons (inputSat h 1863) <|
  TrueClauses.cons (inputSat h 1873) <|
  TrueClauses.cons (inputSat h 1875) <|
  TrueClauses.cons (inputSat h 1881) <|
  TrueClauses.cons (inputSat h 3371) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.cons (inputSat h 21) <|
  TrueClauses.cons (inputSat h 40) <|
  TrueClauses.cons (inputSat h 92) <|
  TrueClauses.cons (step3786 h) <|
  TrueClauses.cons (step3787 h) <|
  TrueClauses.cons (inputSat h 3406) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (inputSat h 1174) <|
  TrueClauses.cons (inputSat h 1199) <|
  TrueClauses.cons (inputSat h 2100) <|
  TrueClauses.cons (inputSat h 2158) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 1478) <|
  TrueClauses.nil

private def c3789 : CNF.Clause Nat := [(219, true), (206, true), (205, true), (218, true), (204, true), (54, true), (203, true), (192, true)]
private theorem step3789 {a} (h : shot23_R5Cnf.Sat a) : (c3789).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (step3788 h) <|
  TrueClauses.cons (inputSat h 1332) <|
  TrueClauses.cons (inputSat h 2209) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.nil

private def c3790 : CNF.Clause Nat := [(219, false), (205, true), (218, true), (204, true), (54, true), (203, true), (192, true)]
private theorem step3790 {a} (h : shot23_R5Cnf.Sat a) : (c3790).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3741 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (inputSat h 1028) <|
  TrueClauses.cons (inputSat h 1053) <|
  TrueClauses.cons (inputSat h 1326) <|
  TrueClauses.cons (inputSat h 1862) <|
  TrueClauses.cons (inputSat h 1944) <|
  TrueClauses.cons (inputSat h 1946) <|
  TrueClauses.cons (inputSat h 1954) <|
  TrueClauses.cons (inputSat h 1962) <|
  TrueClauses.cons (inputSat h 1964) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 43) <|
  TrueClauses.cons (inputSat h 419) <|
  TrueClauses.cons (inputSat h 445) <|
  TrueClauses.cons (inputSat h 471) <|
  TrueClauses.cons (inputSat h 497) <|
  TrueClauses.cons (inputSat h 639) <|
  TrueClauses.cons (inputSat h 665) <|
  TrueClauses.cons (inputSat h 690) <|
  TrueClauses.cons (inputSat h 715) <|
  TrueClauses.cons (inputSat h 740) <|
  TrueClauses.cons (inputSat h 882) <|
  TrueClauses.cons (inputSat h 908) <|
  TrueClauses.cons (inputSat h 933) <|
  TrueClauses.cons (inputSat h 958) <|
  TrueClauses.cons (inputSat h 1149) <|
  TrueClauses.cons (inputSat h 1175) <|
  TrueClauses.cons (inputSat h 1200) <|
  TrueClauses.cons (inputSat h 1231) <|
  TrueClauses.cons (inputSat h 1233) <|
  TrueClauses.cons (inputSat h 1241) <|
  TrueClauses.cons (inputSat h 1243) <|
  TrueClauses.cons (inputSat h 3373) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.cons (inputSat h 272) <|
  TrueClauses.cons (inputSat h 297) <|
  TrueClauses.cons (inputSat h 511) <|
  TrueClauses.cons (inputSat h 95) <|
  TrueClauses.cons (inputSat h 2112) <|
  TrueClauses.cons (inputSat h 2372) <|
  TrueClauses.cons (inputSat h 2395) <|
  TrueClauses.cons (inputSat h 2420) <|
  TrueClauses.cons (inputSat h 2451) <|
  TrueClauses.cons (inputSat h 2453) <|
  TrueClauses.cons (inputSat h 2463) <|
  TrueClauses.cons (inputSat h 2465) <|
  TrueClauses.cons (inputSat h 2468) <|
  TrueClauses.cons (inputSat h 2470) <|
  TrueClauses.cons (inputSat h 2471) <|
  TrueClauses.cons (inputSat h 2472) <|
  TrueClauses.cons (inputSat h 3343) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.cons (step3552 h) <|
  TrueClauses.cons (step3550 h) <|
  TrueClauses.cons (step3539 h) <|
  TrueClauses.cons (inputSat h 228) <|
  TrueClauses.cons (inputSat h 66) <|
  TrueClauses.cons (inputSat h 1139) <|
  TrueClauses.cons (step3587 h) <|
  TrueClauses.cons (inputSat h 3351) <|
  TrueClauses.cons (inputSat h 114) <|
  TrueClauses.cons (inputSat h 18) <|
  TrueClauses.cons (step3749 h) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.cons (inputSat h 861) <|
  TrueClauses.cons (inputSat h 886) <|
  TrueClauses.cons (inputSat h 911) <|
  TrueClauses.cons (inputSat h 1155) <|
  TrueClauses.cons (inputSat h 1180) <|
  TrueClauses.cons (inputSat h 1205) <|
  TrueClauses.cons (inputSat h 1472) <|
  TrueClauses.cons (inputSat h 3364) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.cons (inputSat h 629) <|
  TrueClauses.nil

private def c3791 : CNF.Clause Nat := [(230, true), (201, true), (216, true), (244, true), (231, true), (219, true), (205, true), (218, true), (204, true), (217, true), (203, true), (192, true)]
private theorem step3791 {a} (h : shot23_R5Cnf.Sat a) : (c3791).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.cons (inputSat h 3429) <|
  TrueClauses.cons (inputSat h 1241) <|
  TrueClauses.cons (inputSat h 2422) <|
  TrueClauses.cons (step3585 h) <|
  TrueClauses.nil

private def c3792 : CNF.Clause Nat := [(201, true), (189, true), (240, true), (200, true), (216, true), (244, true), (231, true), (219, true), (205, true), (218, true), (204, true), (217, true), (203, true), (192, true)]
private theorem step3792 {a} (h : shot23_R5Cnf.Sat a) : (c3792).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3791 h) <|
  TrueClauses.cons (inputSat h 1251) <|
  TrueClauses.cons (inputSat h 1818) <|
  TrueClauses.cons (inputSat h 1844) <|
  TrueClauses.cons (inputSat h 2102) <|
  TrueClauses.cons (inputSat h 2186) <|
  TrueClauses.cons (step3751 h) <|
  TrueClauses.nil

private def c3793 : CNF.Clause Nat := [(201, false), (193, true), (181, true), (205, true), (218, true), (204, true), (217, true), (203, true), (192, true)]
private theorem step3793 {a} (h : shot23_R5Cnf.Sat a) : (c3793).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (inputSat h 964) <|
  TrueClauses.cons (inputSat h 1233) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.nil

private def c3794 : CNF.Clause Nat := [(43, true), (55, true), (205, true), (218, true), (204, true), (54, true), (203, true), (192, true)]
private theorem step3794 {a} (h : shot23_R5Cnf.Sat a) : (c3794).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3790 h) <|
  TrueClauses.cons (step3789 h) <|
  TrueClauses.cons (inputSat h 1024) <|
  TrueClauses.cons (inputSat h 1318) <|
  TrueClauses.cons (step3793 h) <|
  TrueClauses.cons (inputSat h 1655) <|
  TrueClauses.cons (inputSat h 1647) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (inputSat h 3406) <|
  TrueClauses.cons (inputSat h 69) <|
  TrueClauses.cons (inputSat h 1219) <|
  TrueClauses.cons (step3791 h) <|
  TrueClauses.cons (inputSat h 1225) <|
  TrueClauses.cons (inputSat h 1251) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.cons (step3792 h) <|
  TrueClauses.cons (inputSat h 32) <|
  TrueClauses.cons (inputSat h 53) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 928) <|
  TrueClauses.nil

private def c3795 : CNF.Clause Nat := [(55, true), (205, true), (218, true), (204, true), (54, true), (203, true), (192, true)]
private theorem step3795 {a} (h : shot23_R5Cnf.Sat a) : (c3795).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3790 h) <|
  TrueClauses.cons (step3789 h) <|
  TrueClauses.cons (inputSat h 1024) <|
  TrueClauses.cons (inputSat h 1318) <|
  TrueClauses.cons (step3793 h) <|
  TrueClauses.cons (inputSat h 1655) <|
  TrueClauses.cons (inputSat h 1647) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (step3794 h) <|
  TrueClauses.cons (inputSat h 43) <|
  TrueClauses.cons (inputSat h 1174) <|
  TrueClauses.cons (inputSat h 1199) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 956) <|
  TrueClauses.cons (inputSat h 973) <|
  TrueClauses.cons (inputSat h 53) <|
  TrueClauses.cons (step3791 h) <|
  TrueClauses.cons (step3792 h) <|
  TrueClauses.cons (inputSat h 2184) <|
  TrueClauses.nil

private def c3796 : CNF.Clause Nat := [(230, false), (246, true), (245, true), (244, true), (234, true), (233, true), (231, true), (220, true), (219, true), (218, true), (217, true)]
private theorem step3796 {a} (h : shot23_R5Cnf.Sat a) : (c3796).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3537 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (step3741 h) <|
  TrueClauses.cons (inputSat h 2188) <|
  TrueClauses.cons (inputSat h 2190) <|
  TrueClauses.cons (inputSat h 2196) <|
  TrueClauses.cons (inputSat h 2198) <|
  TrueClauses.cons (inputSat h 2200) <|
  TrueClauses.cons (inputSat h 2201) <|
  TrueClauses.cons (inputSat h 2203) <|
  TrueClauses.cons (inputSat h 2205) <|
  TrueClauses.cons (inputSat h 3453) <|
  TrueClauses.cons (inputSat h 2802) <|
  TrueClauses.cons (inputSat h 2804) <|
  TrueClauses.cons (inputSat h 2807) <|
  TrueClauses.cons (inputSat h 2809) <|
  TrueClauses.cons (inputSat h 2811) <|
  TrueClauses.cons (inputSat h 2813) <|
  TrueClauses.cons (inputSat h 2814) <|
  TrueClauses.cons (inputSat h 2815) <|
  TrueClauses.cons (inputSat h 2816) <|
  TrueClauses.cons (inputSat h 3485) <|
  TrueClauses.cons (inputSat h 3517) <|
  TrueClauses.cons (inputSat h 3151) <|
  TrueClauses.nil

private def c3797 : CNF.Clause Nat := [(205, true), (218, true), (204, true), (54, true), (203, true), (192, true)]
private theorem step3797 {a} (h : shot23_R5Cnf.Sat a) : (c3797).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3741 h) <|
  TrueClauses.cons (step3790 h) <|
  TrueClauses.cons (step3789 h) <|
  TrueClauses.cons (inputSat h 1024) <|
  TrueClauses.cons (inputSat h 1318) <|
  TrueClauses.cons (inputSat h 1643) <|
  TrueClauses.cons (inputSat h 1647) <|
  TrueClauses.cons (inputSat h 1651) <|
  TrueClauses.cons (inputSat h 1653) <|
  TrueClauses.cons (inputSat h 1655) <|
  TrueClauses.cons (inputSat h 1656) <|
  TrueClauses.cons (inputSat h 1657) <|
  TrueClauses.cons (step3793 h) <|
  TrueClauses.cons (step3796 h) <|
  TrueClauses.cons (step3791 h) <|
  TrueClauses.cons (inputSat h 1875) <|
  TrueClauses.cons (inputSat h 1877) <|
  TrueClauses.cons (step3723 h) <|
  TrueClauses.nil

private def c3798 : CNF.Clause Nat := [(205, false), (204, true), (217, true), (203, true), (192, true)]
private theorem step3798 {a} (h : shot23_R5Cnf.Sat a) : (c3798).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (inputSat h 724) <|
  TrueClauses.cons (inputSat h 750) <|
  TrueClauses.cons (inputSat h 971) <|
  TrueClauses.cons (inputSat h 1022) <|
  TrueClauses.cons (inputSat h 1240) <|
  TrueClauses.cons (inputSat h 1610) <|
  TrueClauses.cons (step3773 h) <|
  TrueClauses.cons (inputSat h 688) <|
  TrueClauses.cons (inputSat h 931) <|
  TrueClauses.cons (inputSat h 3371) <|
  TrueClauses.nil

private def c3799 : CNF.Clause Nat := [(55, false), (94, true), (71, true), (54, true)]
private theorem step3799 {a} (h : shot23_R5Cnf.Sat a) : (c3799).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1534) <|
  TrueClauses.cons (inputSat h 1542) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 2212) <|
  TrueClauses.nil

private def c3800 : CNF.Clause Nat := [(53, true), (55, true), (17, true), (65, true), (42, true), (71, true), (54, true)]
private theorem step3800 {a} (h : shot23_R5Cnf.Sat a) : (c3800).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 610) <|
  TrueClauses.cons (inputSat h 853) <|
  TrueClauses.cons (inputSat h 878) <|
  TrueClauses.cons (inputSat h 1121) <|
  TrueClauses.cons (inputSat h 1145) <|
  TrueClauses.cons (inputSat h 1178) <|
  TrueClauses.cons (inputSat h 1188) <|
  TrueClauses.cons (inputSat h 3362) <|
  TrueClauses.cons (step3753 h) <|
  TrueClauses.cons (inputSat h 833) <|
  TrueClauses.nil

private def c3801 : CNF.Clause Nat := [(204, true), (54, true), (203, true), (192, true)]
private theorem step3801 {a} (h : shot23_R5Cnf.Sat a) : (c3801).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (step3741 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3726 h) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3781 h) <|
  TrueClauses.cons (step3798 h) <|
  TrueClauses.cons (step3797 h) <|
  TrueClauses.cons (inputSat h 71) <|
  TrueClauses.cons (inputSat h 975) <|
  TrueClauses.cons (inputSat h 1027) <|
  TrueClauses.cons (inputSat h 1248) <|
  TrueClauses.cons (inputSat h 1835) <|
  TrueClauses.cons (inputSat h 1861) <|
  TrueClauses.cons (inputSat h 1919) <|
  TrueClauses.cons (inputSat h 1921) <|
  TrueClauses.cons (inputSat h 1927) <|
  TrueClauses.cons (inputSat h 1929) <|
  TrueClauses.cons (inputSat h 1931) <|
  TrueClauses.cons (inputSat h 1933) <|
  TrueClauses.cons (inputSat h 1935) <|
  TrueClauses.cons (inputSat h 1936) <|
  TrueClauses.cons (inputSat h 1937) <|
  TrueClauses.cons (step3773 h) <|
  TrueClauses.cons (inputSat h 3469) <|
  TrueClauses.cons (inputSat h 42) <|
  TrueClauses.cons (inputSat h 392) <|
  TrueClauses.cons (inputSat h 418) <|
  TrueClauses.cons (inputSat h 444) <|
  TrueClauses.cons (inputSat h 470) <|
  TrueClauses.cons (inputSat h 612) <|
  TrueClauses.cons (inputSat h 638) <|
  TrueClauses.cons (inputSat h 663) <|
  TrueClauses.cons (inputSat h 688) <|
  TrueClauses.cons (inputSat h 713) <|
  TrueClauses.cons (inputSat h 855) <|
  TrueClauses.cons (inputSat h 881) <|
  TrueClauses.cons (inputSat h 906) <|
  TrueClauses.cons (inputSat h 931) <|
  TrueClauses.cons (inputSat h 1148) <|
  TrueClauses.cons (inputSat h 1173) <|
  TrueClauses.cons (inputSat h 1206) <|
  TrueClauses.cons (inputSat h 1208) <|
  TrueClauses.cons (inputSat h 1214) <|
  TrueClauses.cons (inputSat h 1216) <|
  TrueClauses.cons (inputSat h 1222) <|
  TrueClauses.cons (inputSat h 2903) <|
  TrueClauses.cons (inputSat h 3371) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.cons (inputSat h 245) <|
  TrueClauses.cons (inputSat h 271) <|
  TrueClauses.cons (inputSat h 485) <|
  TrueClauses.cons (inputSat h 94) <|
  TrueClauses.cons (inputSat h 2353) <|
  TrueClauses.cons (inputSat h 2371) <|
  TrueClauses.cons (inputSat h 2393) <|
  TrueClauses.cons (inputSat h 2424) <|
  TrueClauses.cons (inputSat h 2426) <|
  TrueClauses.cons (inputSat h 2428) <|
  TrueClauses.cons (inputSat h 2434) <|
  TrueClauses.cons (inputSat h 2436) <|
  TrueClauses.cons (inputSat h 2442) <|
  TrueClauses.cons (inputSat h 2443) <|
  TrueClauses.cons (step3722 h) <|
  TrueClauses.cons (inputSat h 3341) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 3064) <|
  TrueClauses.cons (inputSat h 3220) <|
  TrueClauses.cons (inputSat h 3228) <|
  TrueClauses.cons (inputSat h 201) <|
  TrueClauses.cons (inputSat h 65) <|
  TrueClauses.cons (inputSat h 1429) <|
  TrueClauses.cons (inputSat h 3493) <|
  TrueClauses.cons (inputSat h 3349) <|
  TrueClauses.cons (step3754 h) <|
  TrueClauses.cons (inputSat h 113) <|
  TrueClauses.cons (inputSat h 17) <|
  TrueClauses.cons (step3799 h) <|
  TrueClauses.cons (step3800 h) <|
  TrueClauses.cons (inputSat h 1421) <|
  TrueClauses.cons (inputSat h 1443) <|
  TrueClauses.cons (inputSat h 1478) <|
  TrueClauses.cons (inputSat h 1488) <|
  TrueClauses.cons (inputSat h 3418) <|
  TrueClauses.cons (inputSat h 2064) <|
  TrueClauses.cons (inputSat h 2067) <|
  TrueClauses.cons (inputSat h 2069) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 2400) <|
  TrueClauses.cons (inputSat h 2408) <|
  TrueClauses.cons (inputSat h 3476) <|
  TrueClauses.nil

private def c3802 : CNF.Clause Nat := [(212, false), (200, true), (189, true), (202, true)]
private theorem step3802 {a} (h : shot23_R5Cnf.Sat a) : (c3802).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 1162) <|
  TrueClauses.cons (inputSat h 1187) <|
  TrueClauses.cons (inputSat h 1502) <|
  TrueClauses.cons (inputSat h 1754) <|
  TrueClauses.cons (inputSat h 1756) <|
  TrueClauses.cons (inputSat h 1757) <|
  TrueClauses.cons (inputSat h 1765) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.nil

private def c3803 : CNF.Clause Nat := [(213, false), (227, true), (215, true), (214, true), (54, true)]
private theorem step3803 {a} (h : shot23_R5Cnf.Sat a) : (c3803).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 1115) <|
  TrueClauses.cons (inputSat h 1782) <|
  TrueClauses.cons (inputSat h 1794) <|
  TrueClauses.cons (inputSat h 1796) <|
  TrueClauses.cons (inputSat h 1798) <|
  TrueClauses.cons (inputSat h 1799) <|
  TrueClauses.cons (inputSat h 1801) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 1803) <|
  TrueClauses.cons (step3614 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 2691) <|
  TrueClauses.cons (inputSat h 2859) <|
  TrueClauses.cons (inputSat h 3463) <|
  TrueClauses.cons (inputSat h 1575) <|
  TrueClauses.cons (inputSat h 1601) <|
  TrueClauses.cons (inputSat h 2188) <|
  TrueClauses.cons (step3718 h) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.cons (inputSat h 1229) <|
  TrueClauses.nil

private def c3804 : CNF.Clause Nat := [(241, true), (216, true), (213, true), (227, true), (215, true), (214, true), (201, true), (200, true), (217, true)]
private theorem step3804 {a} (h : shot23_R5Cnf.Sat a) : (c3804).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3663 h) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.nil

private def c3805 : CNF.Clause Nat := [(241, false), (213, true), (227, true), (215, true), (214, true), (201, true), (212, true), (200, true)]
private theorem step3805 {a} (h : shot23_R5Cnf.Sat a) : (c3805).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 2371) <|
  TrueClauses.cons (inputSat h 2393) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.nil

private def c3806 : CNF.Clause Nat := [(216, false), (54, true)]
private theorem step3806 {a} (h : shot23_R5Cnf.Sat a) : (c3806).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1295) <|
  TrueClauses.cons (inputSat h 1560) <|
  TrueClauses.cons (inputSat h 1585) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.nil

private def c3807 : CNF.Clause Nat := [(54, true), (213, true), (227, true), (215, true), (214, true), (200, true), (201, true)]
private theorem step3807 {a} (h : shot23_R5Cnf.Sat a) : (c3807).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3806 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3804 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 1574) <|
  TrueClauses.cons (inputSat h 2186) <|
  TrueClauses.cons (inputSat h 2211) <|
  TrueClauses.cons (inputSat h 2420) <|
  TrueClauses.cons (inputSat h 2422) <|
  TrueClauses.cons (inputSat h 2423) <|
  TrueClauses.cons (inputSat h 2432) <|
  TrueClauses.cons (inputSat h 2433) <|
  TrueClauses.cons (inputSat h 3449) <|
  TrueClauses.cons (inputSat h 1299) <|
  TrueClauses.cons (inputSat h 1589) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.nil

private def c3808 : CNF.Clause Nat := [(213, true), (227, true), (201, true), (215, true), (214, true), (200, true)]
private theorem step3808 {a} (h : shot23_R5Cnf.Sat a) : (c3808).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3807 h) <|
  TrueClauses.cons (inputSat h 1445) <|
  TrueClauses.cons (inputSat h 1470) <|
  TrueClauses.cons (inputSat h 1503) <|
  TrueClauses.cons (inputSat h 1505) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1509) <|
  TrueClauses.cons (inputSat h 1513) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3630 h) <|
  TrueClauses.cons (step3632 h) <|
  TrueClauses.cons (inputSat h 93) <|
  TrueClauses.cons (inputSat h 2085) <|
  TrueClauses.cons (inputSat h 2392) <|
  TrueClauses.cons (inputSat h 2394) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.cons (inputSat h 2404) <|
  TrueClauses.cons (inputSat h 2412) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (inputSat h 65) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.cons (inputSat h 2197) <|
  TrueClauses.cons (step3805 h) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2372) <|
  TrueClauses.cons (inputSat h 2380) <|
  TrueClauses.cons (inputSat h 2381) <|
  TrueClauses.cons (inputSat h 2388) <|
  TrueClauses.cons (inputSat h 117) <|
  TrueClauses.cons (inputSat h 3445) <|
  TrueClauses.cons (inputSat h 1194) <|
  TrueClauses.cons (inputSat h 1560) <|
  TrueClauses.cons (inputSat h 1871) <|
  TrueClauses.cons (inputSat h 1879) <|
  TrueClauses.cons (inputSat h 1880) <|
  TrueClauses.cons (inputSat h 1883) <|
  TrueClauses.cons (inputSat h 1884) <|
  TrueClauses.cons (step3547 h) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.nil

private def c3809 : CNF.Clause Nat := [(227, true), (215, true), (201, true), (200, true), (214, true)]
private theorem step3809 {a} (h : shot23_R5Cnf.Sat a) : (c3809).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3808 h) <|
  TrueClauses.cons (inputSat h 66) <|
  TrueClauses.cons (inputSat h 1115) <|
  TrueClauses.cons (inputSat h 1782) <|
  TrueClauses.cons (inputSat h 1794) <|
  TrueClauses.cons (inputSat h 1796) <|
  TrueClauses.cons (inputSat h 1798) <|
  TrueClauses.cons (inputSat h 1799) <|
  TrueClauses.cons (inputSat h 1801) <|
  TrueClauses.cons (inputSat h 1802) <|
  TrueClauses.cons (inputSat h 1803) <|
  TrueClauses.cons (step3803 h) <|
  TrueClauses.cons (step3614 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.cons (inputSat h 1232) <|
  TrueClauses.cons (inputSat h 1445) <|
  TrueClauses.cons (inputSat h 1470) <|
  TrueClauses.cons (inputSat h 1497) <|
  TrueClauses.cons (inputSat h 1505) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1509) <|
  TrueClauses.cons (inputSat h 1513) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (inputSat h 2691) <|
  TrueClauses.cons (inputSat h 2859) <|
  TrueClauses.cons (inputSat h 2860) <|
  TrueClauses.cons (step3630 h) <|
  TrueClauses.cons (step3632 h) <|
  TrueClauses.cons (step3615 h) <|
  TrueClauses.cons (inputSat h 3463) <|
  TrueClauses.cons (inputSat h 2085) <|
  TrueClauses.cons (inputSat h 2392) <|
  TrueClauses.cons (inputSat h 2394) <|
  TrueClauses.cons (inputSat h 3256) <|
  TrueClauses.cons (inputSat h 2188) <|
  TrueClauses.cons (inputSat h 2460) <|
  TrueClauses.cons (step3670 h) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.cons (step3636 h) <|
  TrueClauses.cons (inputSat h 3406) <|
  TrueClauses.cons (inputSat h 1918) <|
  TrueClauses.cons (inputSat h 2179) <|
  TrueClauses.cons (inputSat h 2181) <|
  TrueClauses.cons (inputSat h 72) <|
  TrueClauses.cons (inputSat h 1265) <|
  TrueClauses.cons (inputSat h 3430) <|
  TrueClauses.nil

private def c3810 : CNF.Clause Nat := [(54, false), (227, false)]
private theorem step3810 {a} (h : shot23_R5Cnf.Sat a) : (c3810).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 2109) <|
  TrueClauses.cons (inputSat h 2119) <|
  TrueClauses.cons (inputSat h 2123) <|
  TrueClauses.cons (inputSat h 2111) <|
  TrueClauses.cons (inputSat h 2113) <|
  TrueClauses.cons (inputSat h 2107) <|
  TrueClauses.cons (step3633 h) <|
  TrueClauses.cons (inputSat h 124) <|
  TrueClauses.cons (inputSat h 2117) <|
  TrueClauses.cons (inputSat h 3069) <|
  TrueClauses.cons (inputSat h 2931) <|
  TrueClauses.cons (inputSat h 2120) <|
  TrueClauses.cons (inputSat h 2112) <|
  TrueClauses.cons (inputSat h 2124) <|
  TrueClauses.cons (inputSat h 3071) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.cons (inputSat h 107) <|
  TrueClauses.cons (step3631 h) <|
  TrueClauses.cons (inputSat h 80) <|
  TrueClauses.cons (inputSat h 1445) <|
  TrueClauses.cons (inputSat h 1470) <|
  TrueClauses.cons (inputSat h 1503) <|
  TrueClauses.cons (inputSat h 1505) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.cons (step3630 h) <|
  TrueClauses.cons (step3632 h) <|
  TrueClauses.nil

private def c3811 : CNF.Clause Nat := [(53, true), (54, true), (29, true), (50, true), (80, true)]
private theorem step3811 {a} (h : shot23_R5Cnf.Sat a) : (c3811).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.cons (inputSat h 1138) <|
  TrueClauses.cons (inputSat h 1163) <|
  TrueClauses.cons (inputSat h 1188) <|
  TrueClauses.cons (inputSat h 1430) <|
  TrueClauses.cons (inputSat h 1453) <|
  TrueClauses.cons (inputSat h 1736) <|
  TrueClauses.cons (inputSat h 1753) <|
  TrueClauses.cons (inputSat h 3380) <|
  TrueClauses.cons (inputSat h 3396) <|
  TrueClauses.cons (inputSat h 847) <|
  TrueClauses.nil

private def c3812 : CNF.Clause Nat := [(215, true), (214, true), (201, true), (200, true)]
private theorem step3812 {a} (h : shot23_R5Cnf.Sat a) : (c3812).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3809 h) <|
  TrueClauses.cons (inputSat h 80) <|
  TrueClauses.cons (inputSat h 1144) <|
  TrueClauses.cons (inputSat h 1170) <|
  TrueClauses.cons (inputSat h 1196) <|
  TrueClauses.cons (inputSat h 1222) <|
  TrueClauses.cons (inputSat h 1439) <|
  TrueClauses.cons (inputSat h 1539) <|
  TrueClauses.cons (inputSat h 1745) <|
  TrueClauses.cons (inputSat h 1765) <|
  TrueClauses.cons (inputSat h 1788) <|
  TrueClauses.cons (inputSat h 1863) <|
  TrueClauses.cons (inputSat h 2058) <|
  TrueClauses.cons (inputSat h 2102) <|
  TrueClauses.cons (inputSat h 2107) <|
  TrueClauses.cons (inputSat h 2109) <|
  TrueClauses.cons (inputSat h 2111) <|
  TrueClauses.cons (inputSat h 2112) <|
  TrueClauses.cons (inputSat h 2113) <|
  TrueClauses.cons (inputSat h 2117) <|
  TrueClauses.cons (inputSat h 2119) <|
  TrueClauses.cons (inputSat h 2120) <|
  TrueClauses.cons (inputSat h 2123) <|
  TrueClauses.cons (inputSat h 2124) <|
  TrueClauses.cons (step3609 h) <|
  TrueClauses.cons (step3633 h) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.cons (step3594 h) <|
  TrueClauses.cons (step3684 h) <|
  TrueClauses.cons (inputSat h 124) <|
  TrueClauses.cons (inputSat h 2931) <|
  TrueClauses.cons (inputSat h 3069) <|
  TrueClauses.cons (inputSat h 3071) <|
  TrueClauses.cons (inputSat h 50) <|
  TrueClauses.cons (inputSat h 29) <|
  TrueClauses.cons (inputSat h 410) <|
  TrueClauses.cons (inputSat h 435) <|
  TrueClauses.cons (inputSat h 626) <|
  TrueClauses.cons (inputSat h 651) <|
  TrueClauses.cons (inputSat h 676) <|
  TrueClauses.cons (inputSat h 869) <|
  TrueClauses.cons (inputSat h 871) <|
  TrueClauses.cons (inputSat h 872) <|
  TrueClauses.cons (inputSat h 882) <|
  TrueClauses.cons (inputSat h 3481) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.cons (inputSat h 107) <|
  TrueClauses.cons (inputSat h 722) <|
  TrueClauses.cons (step3631 h) <|
  TrueClauses.cons (inputSat h 3353) <|
  TrueClauses.cons (inputSat h 12) <|
  TrueClauses.cons (step3810 h) <|
  TrueClauses.cons (step3735 h) <|
  TrueClauses.cons (step3761 h) <|
  TrueClauses.cons (step3762 h) <|
  TrueClauses.cons (step3811 h) <|
  TrueClauses.cons (inputSat h 911) <|
  TrueClauses.cons (inputSat h 1180) <|
  TrueClauses.cons (inputSat h 1205) <|
  TrueClauses.cons (inputSat h 1472) <|
  TrueClauses.cons (inputSat h 3384) <|
  TrueClauses.nil

private def c3813 : CNF.Clause Nat := [(188, false), (200, true)]
private theorem step3813 {a} (h : shot23_R5Cnf.Sat a) : (c3813).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1183) <|
  TrueClauses.cons (inputSat h 1191) <|
  TrueClauses.cons (inputSat h 1193) <|
  TrueClauses.cons (step3812 h) <|
  TrueClauses.nil

private def c3814 : CNF.Clause Nat := [(93, true), (116, true), (53, false), (54, true)]
private theorem step3814 {a} (h : shot23_R5Cnf.Sat a) : (c3814).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 1488) <|
  TrueClauses.cons (inputSat h 1478) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.cons (inputSat h 2370) <|
  TrueClauses.cons (inputSat h 2377) <|
  TrueClauses.cons (inputSat h 2379) <|
  TrueClauses.cons (inputSat h 2386) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.cons (inputSat h 3480) <|
  TrueClauses.cons (inputSat h 2170) <|
  TrueClauses.nil

private def c3815 : CNF.Clause Nat := [(215, false), (53, false), (54, true)]
private theorem step3815 {a} (h : shot23_R5Cnf.Sat a) : (c3815).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 1472) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (step3806 h) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 1558) <|
  TrueClauses.cons (inputSat h 1583) <|
  TrueClauses.cons (inputSat h 1835) <|
  TrueClauses.cons (inputSat h 1844) <|
  TrueClauses.cons (inputSat h 1845) <|
  TrueClauses.cons (inputSat h 1848) <|
  TrueClauses.cons (inputSat h 1850) <|
  TrueClauses.cons (inputSat h 1852) <|
  TrueClauses.cons (inputSat h 1853) <|
  TrueClauses.cons (inputSat h 1855) <|
  TrueClauses.cons (inputSat h 1856) <|
  TrueClauses.cons (inputSat h 1857) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.cons (inputSat h 45) <|
  TrueClauses.cons (inputSat h 1291) <|
  TrueClauses.cons (inputSat h 1301) <|
  TrueClauses.cons (inputSat h 3429) <|
  TrueClauses.cons (inputSat h 2515) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.cons (inputSat h 116) <|
  TrueClauses.cons (step3814 h) <|
  TrueClauses.cons (inputSat h 2158) <|
  TrueClauses.cons (inputSat h 2404) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.cons (step3672 h) <|
  TrueClauses.cons (inputSat h 1860) <|
  TrueClauses.cons (inputSat h 1623) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.nil

private def c3816 : CNF.Clause Nat := [(201, true), (176, true), (215, true), (66, true), (65, true), (51, true), (200, true), (79, true)]
private theorem step3816 {a} (h : shot23_R5Cnf.Sat a) : (c3816).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3813 h) <|
  TrueClauses.cons (step3812 h) <|
  TrueClauses.cons (inputSat h 1140) <|
  TrueClauses.cons (inputSat h 1166) <|
  TrueClauses.cons (inputSat h 1432) <|
  TrueClauses.cons (inputSat h 1756) <|
  TrueClauses.cons (inputSat h 1778) <|
  TrueClauses.cons (step3608 h) <|
  TrueClauses.cons (step3593 h) <|
  TrueClauses.nil

private def c3817 : CNF.Clause Nat := [(201, false), (215, true), (54, true)]
private theorem step3817 {a} (h : shot23_R5Cnf.Sat a) : (c3817).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3806 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (inputSat h 914) <|
  TrueClauses.cons (inputSat h 964) <|
  TrueClauses.cons (inputSat h 1233) <|
  TrueClauses.cons (inputSat h 1500) <|
  TrueClauses.cons (inputSat h 1501) <|
  TrueClauses.cons (inputSat h 1519) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.cons (inputSat h 719) <|
  TrueClauses.cons (step3692 h) <|
  TrueClauses.nil

private def c3818 : CNF.Clause Nat := [(53, false), (54, true)]
private theorem step3818 {a} (h : shot23_R5Cnf.Sat a) : (c3818).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3739 h) <|
  TrueClauses.cons (inputSat h 53) <|
  TrueClauses.cons (inputSat h 1421) <|
  TrueClauses.cons (inputSat h 1476) <|
  TrueClauses.cons (inputSat h 1478) <|
  TrueClauses.cons (step3815 h) <|
  TrueClauses.cons (step3817 h) <|
  TrueClauses.cons (step3812 h) <|
  TrueClauses.cons (step3816 h) <|
  TrueClauses.cons (inputSat h 893) <|
  TrueClauses.nil

private def c3819 : CNF.Clause Nat := [(158, true), (170, true), (168, true), (167, true), (169, true), (159, true), (180, true), (178, true), (179, true), (190, true), (160, true)]
private theorem step3819 {a} (h : shot23_R5Cnf.Sat a) : (c3819).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3355) <|
  TrueClauses.nil

private def c3820 : CNF.Clause Nat := [(161, true), (171, true), (179, true), (192, true), (169, true), (160, true), (159, true), (170, true), (180, true), (181, true), (168, true)]
private theorem step3820 {a} (h : shot23_R5Cnf.Sat a) : (c3820).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3357) <|
  TrueClauses.nil

private def c3821 : CNF.Clause Nat := [(174, true), (164, true), (200, true), (165, true), (175, true), (176, true), (166, true), (186, true), (187, true), (188, true), (177, true)]
private theorem step3821 {a} (h : shot23_R5Cnf.Sat a) : (c3821).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 3363) <|
  TrueClauses.nil

private def c3822 : CNF.Clause Nat := [(180, true), (169, true), (179, true), (203, true), (202, true), (167, true), (178, true), (189, true), (168, true), (190, true), (177, true)]
private theorem step3822 {a} (h : shot23_R5Cnf.Sat a) : (c3822).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3369) <|
  TrueClauses.nil

private def c3823 : CNF.Clause Nat := [(170, true), (169, true), (179, true), (178, true), (192, true), (180, true), (203, true), (204, true), (181, true), (190, true), (168, true)]
private theorem step3823 {a} (h : shot23_R5Cnf.Sat a) : (c3823).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3371) <|
  TrueClauses.nil

private def c3824 : CNF.Clause Nat := [(171, true), (182, true), (179, true), (192, true), (180, true), (193, true), (170, true), (181, true), (169, true), (204, true), (205, true)]
private theorem step3824 {a} (h : shot23_R5Cnf.Sat a) : (c3824).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3373) <|
  TrueClauses.nil

private def c3825 : CNF.Clause Nat := [(174, true), (185, true), (200, true), (198, true), (188, true), (187, true), (175, true), (176, true), (213, true), (212, true), (186, true)]
private theorem step3825 {a} (h : shot23_R5Cnf.Sat a) : (c3825).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 3379) <|
  TrueClauses.nil

private def c3826 : CNF.Clause Nat := [(175, true), (186, true), (214, true), (189, true), (200, true), (188, true), (201, true), (177, true), (213, true), (187, true), (176, true)]
private theorem step3826 {a} (h : shot23_R5Cnf.Sat a) : (c3826).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (inputSat h 3381) <|
  TrueClauses.nil

private def c3827 : CNF.Clause Nat := [(190, true), (203, true), (215, true), (179, true), (178, true), (189, true), (188, true), (201, true), (177, true), (216, true), (202, true)]
private theorem step3827 {a} (h : shot23_R5Cnf.Sat a) : (c3827).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3385) <|
  TrueClauses.nil

private def c3828 : CNF.Clause Nat := [(32, true), (31, true), (42, true), (44, true), (43, true), (55, true)]
private theorem step3828 {a} (h : shot23_R5Cnf.Sat a) : (c3828).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 3386) <|
  TrueClauses.nil

private def c3829 : CNF.Clause Nat := [(33, true), (32, true), (43, true), (44, true), (45, true)]
private theorem step3829 {a} (h : shot23_R5Cnf.Sat a) : (c3829).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 3388) <|
  TrueClauses.nil

private def c3830 : CNF.Clause Nat := [(181, true), (193, true), (180, true), (218, true), (205, true), (192, true), (203, true), (179, true), (190, true), (217, true), (204, true)]
private theorem step3830 {a} (h : shot23_R5Cnf.Sat a) : (c3830).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3389) <|
  TrueClauses.nil

private def c3831 : CNF.Clause Nat := [(34, true), (33, true), (58, true), (46, true), (44, true), (45, true)]
private theorem step3831 {a} (h : shot23_R5Cnf.Sat a) : (c3831).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 3390) <|
  TrueClauses.nil

private def c3832 : CNF.Clause Nat := [(181, true), (194, true), (206, true), (182, true), (193, true), (192, true), (204, true), (219, true), (180, true), (218, true), (205, true)]
private theorem step3832 {a} (h : shot23_R5Cnf.Sat a) : (c3832).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3391) <|
  TrueClauses.nil

private def c3833 : CNF.Clause Nat := [(197, true), (225, true), (185, true), (187, true), (198, true), (200, true), (213, true), (212, true), (186, true), (211, true)]
private theorem step3833 {a} (h : shot23_R5Cnf.Sat a) : (c3833).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 3397) <|
  TrueClauses.nil

private def c3834 : CNF.Clause Nat := [(186, true), (198, true), (214, true), (212, true), (187, true), (188, true), (227, true), (201, true), (213, true), (200, true)]
private theorem step3834 {a} (h : shot23_R5Cnf.Sat a) : (c3834).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 3399) <|
  TrueClauses.nil

private def c3835 : CNF.Clause Nat := [(187, true), (214, true), (215, true), (213, true), (189, true), (201, true), (188, true), (200, true), (202, true), (227, true)]
private theorem step3835 {a} (h : shot23_R5Cnf.Sat a) : (c3835).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3401) <|
  TrueClauses.nil

private def c3836 : CNF.Clause Nat := [(190, true), (203, true), (201, true), (216, true), (189, true), (200, true), (202, true), (214, true), (215, true), (188, true)]
private theorem step3836 {a} (h : shot23_R5Cnf.Sat a) : (c3836).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3403) <|
  TrueClauses.nil

private def c3837 : CNF.Clause Nat := [(69, true), (43, true), (54, true), (55, true), (42, true), (68, true)]
private theorem step3837 {a} (h : shot23_R5Cnf.Sat a) : (c3837).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 3404) <|
  TrueClauses.nil

private def c3838 : CNF.Clause Nat := [(204, true), (190, true), (230, true), (189, true), (217, true), (202, true), (201, true), (216, true), (215, true), (203, true)]
private theorem step3838 {a} (h : shot23_R5Cnf.Sat a) : (c3838).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3405) <|
  TrueClauses.nil

private def c3839 : CNF.Clause Nat := [(69, true), (43, true), (55, true), (70, true), (44, true)]
private theorem step3839 {a} (h : shot23_R5Cnf.Sat a) : (c3839).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 3406) <|
  TrueClauses.nil

private def c3840 : CNF.Clause Nat := [(205, true), (192, true), (190, true), (204, true), (216, true), (203, true), (202, true), (231, true), (217, true), (230, true), (218, true)]
private theorem step3840 {a} (h : shot23_R5Cnf.Sat a) : (c3840).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3407) <|
  TrueClauses.nil

private def c3841 : CNF.Clause Nat := [(58, true), (71, true), (70, true), (45, true), (44, true)]
private theorem step3841 {a} (h : shot23_R5Cnf.Sat a) : (c3841).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 3408) <|
  TrueClauses.nil

private def c3842 : CNF.Clause Nat := [(193, true), (206, true), (205, true), (203, true), (204, true), (231, true), (217, true), (219, true), (232, true), (192, true), (218, true)]
private theorem step3842 {a} (h : shot23_R5Cnf.Sat a) : (c3842).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (inputSat h 3409) <|
  TrueClauses.nil

private def c3843 : CNF.Clause Nat := [(72, true), (71, true), (59, true), (58, true), (45, true), (46, true)]
private theorem step3843 {a} (h : shot23_R5Cnf.Sat a) : (c3843).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 3410) <|
  TrueClauses.nil

private def c3844 : CNF.Clause Nat := [(210, true), (197, true), (224, true), (198, true), (237, true), (213, true), (212, true), (225, true), (211, true), (238, true)]
private theorem step3844 {a} (h : shot23_R5Cnf.Sat a) : (c3844).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 3417) <|
  TrueClauses.nil

private def c3845 : CNF.Clause Nat := [(225, true), (238, true), (213, true), (198, true), (211, true), (214, true), (239, true), (200, true), (212, true), (227, true)]
private theorem step3845 {a} (h : shot23_R5Cnf.Sat a) : (c3845).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 3419) <|
  TrueClauses.nil

private def c3846 : CNF.Clause Nat := [(239, true), (212, true), (214, true), (201, true), (200, true), (240, true), (215, true), (213, true), (227, true)]
private theorem step3846 {a} (h : shot23_R5Cnf.Sat a) : (c3846).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3421) <|
  TrueClauses.nil

private def c3847 : CNF.Clause Nat := [(66, true), (80, true), (53, true), (67, true), (54, true)]
private theorem step3847 {a} (h : shot23_R5Cnf.Sat a) : (c3847).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3626 h) <|
  TrueClauses.nil

private def c3848 : CNF.Clause Nat := [(215, true), (214, true), (241, true), (216, true), (202, true), (227, true), (200, true), (201, true), (213, true), (240, true)]
private theorem step3848 {a} (h : shot23_R5Cnf.Sat a) : (c3848).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3423) <|
  TrueClauses.nil

private def c3849 : CNF.Clause Nat := [(82, true), (69, true), (54, true), (68, true), (67, true), (55, true)]
private theorem step3849 {a} (h : shot23_R5Cnf.Sat a) : (c3849).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 3424) <|
  TrueClauses.nil

private def c3850 : CNF.Clause Nat := [(241, true), (203, true), (217, true), (216, true), (215, true), (202, true), (242, true), (201, true), (214, true), (230, true)]
private theorem step3850 {a} (h : shot23_R5Cnf.Sat a) : (c3850).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3425) <|
  TrueClauses.nil

private def c3851 : CNF.Clause Nat := [(82, true), (69, true), (70, true), (68, true), (83, true), (55, true)]
private theorem step3851 {a} (h : shot23_R5Cnf.Sat a) : (c3851).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (inputSat h 3426) <|
  TrueClauses.nil

private def c3852 : CNF.Clause Nat := [(218, true), (231, true), (230, true), (242, true), (204, true), (217, true), (216, true), (243, true), (215, true), (203, true), (202, true)]
private theorem step3852 {a} (h : shot23_R5Cnf.Sat a) : (c3852).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3427) <|
  TrueClauses.nil

private def c3853 : CNF.Clause Nat := [(84, true), (71, true), (69, true), (70, true), (83, true)]
private theorem step3853 {a} (h : shot23_R5Cnf.Sat a) : (c3853).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3704 h) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 3428) <|
  TrueClauses.nil

private def c3854 : CNF.Clause Nat := [(72, true), (71, true), (85, true), (84, true), (70, true), (58, true)]
private theorem step3854 {a} (h : shot23_R5Cnf.Sat a) : (c3854).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (inputSat h 3430) <|
  TrueClauses.nil

private def c3855 : CNF.Clause Nat := [(250, true), (224, true), (213, true), (211, true), (225, true), (249, true), (239, true), (237, true), (227, true), (212, true), (238, true)]
private theorem step3855 {a} (h : shot23_R5Cnf.Sat a) : (c3855).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 3439) <|
  TrueClauses.nil

private def c3856 : CNF.Clause Nat := [(238, true), (250, true), (214, true), (225, true), (240, true), (213, true), (251, true), (227, true), (239, true), (212, true)]
private theorem step3856 {a} (h : shot23_R5Cnf.Sat a) : (c3856).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (inputSat h 3441) <|
  TrueClauses.nil

private def c3857 : CNF.Clause Nat := [(92, true), (93, true), (67, true), (80, true), (66, true), (79, true)]
private theorem step3857 {a} (h : shot23_R5Cnf.Sat a) : (c3857).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 3442) <|
  TrueClauses.nil

private def c3858 : CNF.Clause Nat := [(239, true), (251, true), (213, true), (214, true), (227, true), (252, true), (240, true), (215, true), (241, true)]
private theorem step3858 {a} (h : shot23_R5Cnf.Sat a) : (c3858).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3443) <|
  TrueClauses.nil

private def c3859 : CNF.Clause Nat := [(94, true), (82, true), (67, true), (68, true), (80, true), (93, true)]
private theorem step3859 {a} (h : shot23_R5Cnf.Sat a) : (c3859).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 3444) <|
  TrueClauses.nil

private def c3860 : CNF.Clause Nat := [(242, true), (230, true), (215, true), (227, true), (240, true), (241, true), (216, true), (252, true), (253, true), (214, true)]
private theorem step3860 {a} (h : shot23_R5Cnf.Sat a) : (c3860).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3445) <|
  TrueClauses.nil

private def c3861 : CNF.Clause Nat := [(95, true), (82, true), (69, true), (83, true), (68, true), (94, true)]
private theorem step3861 {a} (h : shot23_R5Cnf.Sat a) : (c3861).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 3446) <|
  TrueClauses.nil

private def c3862 : CNF.Clause Nat := [(231, true), (243, true), (253, true), (230, true), (215, true), (242, true), (254, true), (217, true), (241, true), (216, true)]
private theorem step3862 {a} (h : shot23_R5Cnf.Sat a) : (c3862).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3447) <|
  TrueClauses.nil

private def c3863 : CNF.Clause Nat := [(84, true), (95, true), (70, true), (83, true), (69, true), (82, true)]
private theorem step3863 {a} (h : shot23_R5Cnf.Sat a) : (c3863).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3448) <|
  TrueClauses.nil

private def c3864 : CNF.Clause Nat := [(255, true), (244, true), (231, true), (217, true), (218, true), (254, true), (242, true), (230, true), (243, true), (216, true), (232, true)]
private theorem step3864 {a} (h : shot23_R5Cnf.Sat a) : (c3864).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3449) <|
  TrueClauses.nil

private def c3865 : CNF.Clause Nat := [(84, true), (71, true), (70, true), (83, true), (97, true), (85, true)]
private theorem step3865 {a} (h : shot23_R5Cnf.Sat a) : (c3865).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3450) <|
  TrueClauses.nil

private def c3866 : CNF.Clause Nat := [(260, true), (261, true), (251, true), (237, true), (227, true), (225, true), (240, true), (239, true), (250, true), (238, true), (249, true)]
private theorem step3866 {a} (h : shot23_R5Cnf.Sat a) : (c3866).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 3459) <|
  TrueClauses.nil

private def c3867 : CNF.Clause Nat := [(261, true), (250, true), (238, true), (240, true), (241, true), (239, true), (252, true), (262, true), (251, true), (227, true)]
private theorem step3867 {a} (h : shot23_R5Cnf.Sat a) : (c3867).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (inputSat h 3461) <|
  TrueClauses.nil

private def c3868 : CNF.Clause Nat := [(104, true), (94, true), (105, true), (93, true), (92, true), (80, true)]
private theorem step3868 {a} (h : shot23_R5Cnf.Sat a) : (c3868).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 3462) <|
  TrueClauses.nil

private def c3869 : CNF.Clause Nat := [(263, true), (262, true), (242, true), (253, true), (241, true), (239, true), (240, true), (252, true), (227, true), (251, true)]
private theorem step3869 {a} (h : shot23_R5Cnf.Sat a) : (c3869).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3463) <|
  TrueClauses.nil

private def c3870 : CNF.Clause Nat := [(105, true), (82, true), (106, true), (93, true), (94, true), (95, true)]
private theorem step3870 {a} (h : shot23_R5Cnf.Sat a) : (c3870).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (inputSat h 3464) <|
  TrueClauses.nil

private def c3871 : CNF.Clause Nat := [(264, true), (263, true), (243, true), (240, true), (230, true), (241, true), (252, true), (253, true), (254, true), (242, true)]
private theorem step3871 {a} (h : shot23_R5Cnf.Sat a) : (c3871).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3465) <|
  TrueClauses.nil

private def c3872 : CNF.Clause Nat := [(95, true), (107, true), (106, true), (82, true), (83, true), (94, true)]
private theorem step3872 {a} (h : shot23_R5Cnf.Sat a) : (c3872).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3466) <|
  TrueClauses.nil

private def c3873 : CNF.Clause Nat := [(244, true), (264, true), (265, true), (255, true), (242, true), (254, true), (231, true), (243, true), (241, true), (230, true), (253, true)]
private theorem step3873 {a} (h : shot23_R5Cnf.Sat a) : (c3873).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (inputSat h 3467) <|
  TrueClauses.nil

private def c3874 : CNF.Clause Nat := [(108, true), (107, true), (83, true), (97, true), (84, true), (95, true)]
private theorem step3874 {a} (h : shot23_R5Cnf.Sat a) : (c3874).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3468) <|
  TrueClauses.nil

private def c3875 : CNF.Clause Nat := [(109, true), (108, true), (97, true), (84, true), (98, true), (85, true)]
private theorem step3875 {a} (h : shot23_R5Cnf.Sat a) : (c3875).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3470) <|
  TrueClauses.nil

private def c3876 : CNF.Clause Nat := [(118, true), (108, true), (106, true), (107, true), (117, true), (95, true)]
private theorem step3876 {a} (h : shot23_R5Cnf.Sat a) : (c3876).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3484) <|
  TrueClauses.nil

private def c3877 : CNF.Clause Nat := [(118, true), (119, true), (107, true), (108, true), (109, true), (97, true)]
private theorem step3877 {a} (h : shot23_R5Cnf.Sat a) : (c3877).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3566 h) <|
  TrueClauses.cons (inputSat h 3486) <|
  TrueClauses.nil

private def c3878 : CNF.Clause Nat := [(286, true), (292, true), (266, true), (275, true), (276, true), (277, true), (268, true), (278, true), (284, true), (267, true), (285, true)]
private theorem step3878 {a} (h : shot23_R5Cnf.Sat a) : (c3878).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3537 h) <|
  TrueClauses.cons (inputSat h 3517) <|
  TrueClauses.nil

private def c3879 : CNF.Clause Nat := [(255, false), (263, true), (243, true)]
private theorem step3879 {a} (h : shot23_R5Cnf.Sat a) : (c3879).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3540 h) <|
  TrueClauses.nil

private def c3880 : CNF.Clause Nat := [(265, false), (263, true), (203, true), (264, true), (243, true), (188, true)]
private theorem step3880 {a} (h : shot23_R5Cnf.Sat a) : (c3880).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3580 h) <|
  TrueClauses.cons (step3547 h) <|
  TrueClauses.nil

private def c3881 : CNF.Clause Nat := [(127, false), (125, true), (108, true), (102, true)]
private theorem step3881 {a} (h : shot23_R5Cnf.Sat a) : (c3881).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3568 h) <|
  TrueClauses.nil

private def c3882 : CNF.Clause Nat := [(108, true), (82, false)]
private theorem step3882 {a} (h : shot23_R5Cnf.Sat a) : (c3882).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3571 h) <|
  TrueClauses.nil

private def c3883 : CNF.Clause Nat := [(30, true), (68, false)]
private theorem step3883 {a} (h : shot23_R5Cnf.Sat a) : (c3883).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3572 h) <|
  TrueClauses.nil

private def c3884 : CNF.Clause Nat := [(125, true), (102, true), (82, true), (67, true), (68, true), (80, true)]
private theorem step3884 {a} (h : shot23_R5Cnf.Sat a) : (c3884).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3591 h) <|
  TrueClauses.nil

private def c3885 : CNF.Clause Nat := [(261, true), (262, true), (241, true), (239, true), (186, true), (240, true), (251, true), (227, true), (252, true), (201, true), (250, true)]
private theorem step3885 {a} (h : shot23_R5Cnf.Sat a) : (c3885).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3582 h) <|
  TrueClauses.nil

private def c3886 : CNF.Clause Nat := [(239, false), (240, true), (227, true), (186, true), (210, true), (201, true), (241, true)]
private theorem step3886 {a} (h : shot23_R5Cnf.Sat a) : (c3886).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3583 h) <|
  TrueClauses.nil

private def c3887 : CNF.Clause Nat := [(284, true), (268, true), (252, true), (240, true), (227, true), (261, true), (239, true), (273, true), (186, true), (255, true), (201, true), (241, true), (251, true)]
private theorem step3887 {a} (h : shot23_R5Cnf.Sat a) : (c3887).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3587 h) <|
  TrueClauses.nil

private def c3888 : CNF.Clause Nat := [(268, true), (273, true), (227, true), (217, true), (240, true), (255, true), (186, true), (284, true), (261, true), (201, true), (210, true), (241, true), (179, true)]
private theorem step3888 {a} (h : shot23_R5Cnf.Sat a) : (c3888).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3589 h) <|
  TrueClauses.nil

private def c3889 : CNF.Clause Nat := [(186, true), (185, true), (213, true), (212, true), (201, true), (198, true), (187, true), (200, true), (176, true), (188, true)]
private theorem step3889 {a} (h : shot23_R5Cnf.Sat a) : (c3889).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3593 h) <|
  TrueClauses.nil

private def c3890 : CNF.Clause Nat := [(186, true), (185, true), (213, true), (241, true), (200, true), (198, true), (202, true), (187, true), (176, true), (201, true), (188, true)]
private theorem step3890 {a} (h : shot23_R5Cnf.Sat a) : (c3890).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3594 h) <|
  TrueClauses.nil

private def c3891 : CNF.Clause Nat := [(249, false), (241, true)]
private theorem step3891 {a} (h : shot23_R5Cnf.Sat a) : (c3891).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3597 h) <|
  TrueClauses.nil

private def c3892 : CNF.Clause Nat := [(250, true), (224, true), (227, true), (200, true), (213, true), (186, true), (239, true), (238, true), (185, true), (212, true), (211, true), (225, true), (249, true)]
private theorem step3892 {a} (h : shot23_R5Cnf.Sat a) : (c3892).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3598 h) <|
  TrueClauses.nil

private def c3893 : CNF.Clause Nat := [(239, false), (241, true), (168, true), (201, true), (185, true), (176, true), (200, true), (202, true), (213, true), (186, true)]
private theorem step3893 {a} (h : shot23_R5Cnf.Sat a) : (c3893).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3600 h) <|
  TrueClauses.nil

private def c3894 : CNF.Clause Nat := [(224, true), (250, true), (185, true), (211, true), (213, true), (239, true), (200, true), (241, true), (212, true), (227, true), (186, true), (225, true)]
private theorem step3894 {a} (h : shot23_R5Cnf.Sat a) : (c3894).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3601 h) <|
  TrueClauses.nil

private def c3895 : CNF.Clause Nat := [(174, true), (164, true), (188, true), (187, true), (175, true), (165, true), (201, false), (176, true), (200, true), (186, true)]
private theorem step3895 {a} (h : shot23_R5Cnf.Sat a) : (c3895).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3602 h) <|
  TrueClauses.nil

private def c3896 : CNF.Clause Nat := [(261, false), (262, true), (241, true), (240, true), (214, true), (239, true), (215, true), (213, true), (227, true), (253, true)]
private theorem step3896 {a} (h : shot23_R5Cnf.Sat a) : (c3896).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3616 h) <|
  TrueClauses.nil

private def c3897 : CNF.Clause Nat := [(262, true), (164, true), (215, true), (241, true), (224, true), (240, true), (214, true), (213, true), (250, true), (253, true), (239, true), (227, true), (252, true)]
private theorem step3897 {a} (h : shot23_R5Cnf.Sat a) : (c3897).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3620 h) <|
  TrueClauses.nil

private def c3898 : CNF.Clause Nat := [(164, true), (68, false), (262, true), (224, true), (239, true), (214, true), (227, true)]
private theorem step3898 {a} (h : shot23_R5Cnf.Sat a) : (c3898).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3623 h) <|
  TrueClauses.nil

private def c3899 : CNF.Clause Nat := [(164, true), (271, true), (262, true), (224, true), (239, true), (214, true), (68, false)]
private theorem step3899 {a} (h : shot23_R5Cnf.Sat a) : (c3899).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3624 h) <|
  TrueClauses.nil

private def c3900 : CNF.Clause Nat := [(214, false), (54, false), (241, true)]
private theorem step3900 {a} (h : shot23_R5Cnf.Sat a) : (c3900).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3627 h) <|
  TrueClauses.nil

private def c3901 : CNF.Clause Nat := [(54, false), (198, true), (176, true), (187, true), (188, true), (200, true), (186, true), (213, true), (241, true)]
private theorem step3901 {a} (h : shot23_R5Cnf.Sat a) : (c3901).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3628 h) <|
  TrueClauses.nil

private def c3902 : CNF.Clause Nat := [(224, true), (239, true), (187, true), (186, true), (200, true), (213, true), (176, true), (188, true), (215, true), (241, true), (54, false)]
private theorem step3902 {a} (h : shot23_R5Cnf.Sat a) : (c3902).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3656 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3629 h) <|
  TrueClauses.nil

private def c3903 : CNF.Clause Nat := [(82, true), (92, true), (93, true), (68, true), (67, true), (80, true), (66, true)]
private theorem step3903 {a} (h : shot23_R5Cnf.Sat a) : (c3903).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3669 h) <|
  TrueClauses.cons (step3632 h) <|
  TrueClauses.nil

private def c3904 : CNF.Clause Nat := [(252, true), (230, true), (214, true), (215, true), (213, true), (240, true), (227, true), (241, true), (239, true), (216, true)]
private theorem step3904 {a} (h : shot23_R5Cnf.Sat a) : (c3904).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3658 h) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3634 h) <|
  TrueClauses.nil

private def c3905 : CNF.Clause Nat := [(284, true), (219, true), (215, true), (252, true), (262, true), (214, true), (241, true), (213, false), (239, true), (227, true), (256, true), (264, true), (230, true), (240, true)]
private theorem step3905 {a} (h : shot23_R5Cnf.Sat a) : (c3905).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3636 h) <|
  TrueClauses.nil

private def c3906 : CNF.Clause Nat := [(256, true), (262, true), (215, true), (227, true), (214, true), (219, true), (241, true), (252, true), (239, true), (167, true), (284, true), (264, true), (175, true), (230, true), (212, true), (240, true), (201, true)]
private theorem step3906 {a} (h : shot23_R5Cnf.Sat a) : (c3906).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3638 h) <|
  TrueClauses.nil

private def c3907 : CNF.Clause Nat := [(239, true), (241, true), (252, true), (240, true), (215, true), (227, true), (213, true), (214, true), (212, false)]
private theorem step3907 {a} (h : shot23_R5Cnf.Sat a) : (c3907).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3640 h) <|
  TrueClauses.nil

private def c3908 : CNF.Clause Nat := [(230, true), (239, true), (240, true), (213, true), (227, true), (252, true), (215, true), (214, true), (241, true)]
private theorem step3908 {a} (h : shot23_R5Cnf.Sat a) : (c3908).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3680 h) <|
  TrueClauses.cons (step3659 h) <|
  TrueClauses.nil

private def c3909 : CNF.Clause Nat := [(192, false), (169, true), (190, true), (203, true), (230, true), (216, true), (217, true), (204, true), (179, true), (215, true), (177, true)]
private theorem step3909 {a} (h : shot23_R5Cnf.Sat a) : (c3909).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3716 h) <|
  TrueClauses.cons (step3692 h) <|
  TrueClauses.nil

private def c3910 : CNF.Clause Nat := [(73, true), (72, true), (85, true), (70, true), (44, true), (58, true), (71, true)]
private theorem step3910 {a} (h : shot23_R5Cnf.Sat a) : (c3910).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3706 h) <|
  TrueClauses.nil

private def c3911 : CNF.Clause Nat := [(73, true), (72, true), (83, true), (70, true), (97, true), (44, true), (85, true), (71, true)]
private theorem step3911 {a} (h : shot23_R5Cnf.Sat a) : (c3911).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3708 h) <|
  TrueClauses.nil

private def c3912 : CNF.Clause Nat := [(25, true), (71, false), (4, true), (34, true), (44, true)]
private theorem step3912 {a} (h : shot23_R5Cnf.Sat a) : (c3912).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3709 h) <|
  TrueClauses.nil

private def c3913 : CNF.Clause Nat := [(4, true), (25, true), (45, true), (70, true), (32, true), (43, true), (44, true)]
private theorem step3913 {a} (h : shot23_R5Cnf.Sat a) : (c3913).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3712 h) <|
  TrueClauses.nil

private def c3914 : CNF.Clause Nat := [(4, true), (25, true), (70, true), (32, true), (43, true), (73, true), (44, true)]
private theorem step3914 {a} (h : shot23_R5Cnf.Sat a) : (c3914).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3777 h) <|
  TrueClauses.cons (step3713 h) <|
  TrueClauses.nil

private def c3915 : CNF.Clause Nat := [(215, true), (200, true), (201, true), (54, true)]
private theorem step3915 {a} (h : shot23_R5Cnf.Sat a) : (c3915).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3813 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3806 h) <|
  TrueClauses.cons (step3812 h) <|
  TrueClauses.cons (inputSat h 919) <|
  TrueClauses.cons (inputSat h 945) <|
  TrueClauses.cons (inputSat h 1216) <|
  TrueClauses.cons (inputSat h 1241) <|
  TrueClauses.cons (inputSat h 1556) <|
  TrueClauses.cons (inputSat h 1818) <|
  TrueClauses.cons (step3838 h) <|
  TrueClauses.cons (step3827 h) <|
  TrueClauses.cons (inputSat h 970) <|
  TrueClauses.nil

private def c3916 : CNF.Clause Nat := [(40, false), (20, true), (54, true)]
private theorem step3916 {a} (h : shot23_R5Cnf.Sat a) : (c3916).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3818 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 633) <|
  TrueClauses.cons (inputSat h 876) <|
  TrueClauses.cons (inputSat h 901) <|
  TrueClauses.cons (inputSat h 1145) <|
  TrueClauses.cons (inputSat h 1147) <|
  TrueClauses.cons (inputSat h 3366) <|
  TrueClauses.cons (inputSat h 3402) <|
  TrueClauses.cons (inputSat h 940) <|
  TrueClauses.nil

private def c3917 : CNF.Clause Nat := [(69, false), (215, false), (54, true)]
private theorem step3917 {a} (h : shot23_R5Cnf.Sat a) : (c3917).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 1558) <|
  TrueClauses.cons (inputSat h 1853) <|
  TrueClauses.cons (step3806 h) <|
  TrueClauses.cons (inputSat h 1583) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.cons (inputSat h 1291) <|
  TrueClauses.cons (inputSat h 1835) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (inputSat h 1844) <|
  TrueClauses.cons (inputSat h 1845) <|
  TrueClauses.cons (inputSat h 1301) <|
  TrueClauses.cons (inputSat h 3429) <|
  TrueClauses.cons (inputSat h 97) <|
  TrueClauses.cons (inputSat h 45) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3728 h) <|
  TrueClauses.cons (step3717 h) <|
  TrueClauses.cons (inputSat h 1860) <|
  TrueClauses.cons (inputSat h 1870) <|
  TrueClauses.cons (step3841 h) <|
  TrueClauses.cons (step3865 h) <|
  TrueClauses.cons (inputSat h 1623) <|
  TrueClauses.nil

private def c3918 : CNF.Clause Nat := [(82, false), (116, true)]
private theorem step3918 {a} (h : shot23_R5Cnf.Sat a) : (c3918).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (inputSat h 2160) <|
  TrueClauses.cons (inputSat h 2162) <|
  TrueClauses.cons (inputSat h 2168) <|
  TrueClauses.cons (inputSat h 2170) <|
  TrueClauses.cons (inputSat h 2172) <|
  TrueClauses.cons (step3882 h) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.cons (inputSat h 2746) <|
  TrueClauses.nil

private def c3919 : CNF.Clause Nat := [(215, false), (54, true)]
private theorem step3919 {a} (h : shot23_R5Cnf.Sat a) : (c3919).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3681 h) <|
  TrueClauses.cons (step3806 h) <|
  TrueClauses.cons (step3778 h) <|
  TrueClauses.cons (step3725 h) <|
  TrueClauses.cons (step3689 h) <|
  TrueClauses.cons (inputSat h 920) <|
  TrueClauses.cons (inputSat h 946) <|
  TrueClauses.cons (inputSat h 972) <|
  TrueClauses.cons (inputSat h 1218) <|
  TrueClauses.cons (inputSat h 1243) <|
  TrueClauses.cons (inputSat h 1558) <|
  TrueClauses.cons (inputSat h 1583) <|
  TrueClauses.cons (inputSat h 1835) <|
  TrueClauses.cons (inputSat h 1844) <|
  TrueClauses.cons (inputSat h 1845) <|
  TrueClauses.cons (inputSat h 1848) <|
  TrueClauses.cons (inputSat h 1850) <|
  TrueClauses.cons (inputSat h 1852) <|
  TrueClauses.cons (inputSat h 1853) <|
  TrueClauses.cons (inputSat h 1855) <|
  TrueClauses.cons (inputSat h 1856) <|
  TrueClauses.cons (inputSat h 1857) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.cons (inputSat h 45) <|
  TrueClauses.cons (inputSat h 693) <|
  TrueClauses.cons (inputSat h 719) <|
  TrueClauses.cons (inputSat h 987) <|
  TrueClauses.cons (inputSat h 1291) <|
  TrueClauses.cons (inputSat h 1301) <|
  TrueClauses.cons (step3822 h) <|
  TrueClauses.cons (inputSat h 3429) <|
  TrueClauses.cons (inputSat h 20) <|
  TrueClauses.cons (inputSat h 2515) <|
  TrueClauses.cons (step3871 h) <|
  TrueClauses.cons (inputSat h 116) <|
  TrueClauses.cons (step3917 h) <|
  TrueClauses.cons (step3918 h) <|
  TrueClauses.cons (step3849 h) <|
  TrueClauses.cons (inputSat h 915) <|
  TrueClauses.cons (inputSat h 940) <|
  TrueClauses.cons (inputSat h 965) <|
  TrueClauses.cons (inputSat h 1209) <|
  TrueClauses.cons (inputSat h 1234) <|
  TrueClauses.cons (inputSat h 3368) <|
  TrueClauses.cons (step3829 h) <|
  TrueClauses.cons (inputSat h 683) <|
  TrueClauses.nil

private def c3920 : CNF.Clause Nat := [(201, true), (54, true)]
private theorem step3920 {a} (h : shot23_R5Cnf.Sat a) : (c3920).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3919 h) <|
  TrueClauses.cons (step3740 h) <|
  TrueClauses.cons (step3767 h) <|
  TrueClauses.cons (step3806 h) <|
  TrueClauses.cons (step3915 h) <|
  TrueClauses.cons (inputSat h 912) <|
  TrueClauses.cons (inputSat h 937) <|
  TrueClauses.cons (inputSat h 1181) <|
  TrueClauses.cons (inputSat h 1206) <|
  TrueClauses.cons (inputSat h 1231) <|
  TrueClauses.cons (inputSat h 1474) <|
  TrueClauses.cons (step3827 h) <|
  TrueClauses.cons (inputSat h 962) <|
  TrueClauses.cons (inputSat h 970) <|
  TrueClauses.cons (step3801 h) <|
  TrueClauses.nil

private def c3921 : CNF.Clause Nat := [(54, true)]
private theorem step3921 {a} (h : shot23_R5Cnf.Sat a) : (c3921).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3919 h) <|
  TrueClauses.cons (step3920 h) <|
  TrueClauses.cons (step3817 h) <|
  TrueClauses.nil

private def c3922 : CNF.Clause Nat := [(201, false)]
private theorem step3922 {a} (h : shot23_R5Cnf.Sat a) : (c3922).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 54) <|
  TrueClauses.nil

private def c3923 : CNF.Clause Nat := [(29, false)]
private theorem step3923 {a} (h : shot23_R5Cnf.Sat a) : (c3923).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 888) <|
  TrueClauses.nil

private def c3924 : CNF.Clause Nat := [(30, false)]
private theorem step3924 {a} (h : shot23_R5Cnf.Sat a) : (c3924).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 913) <|
  TrueClauses.nil

private def c3925 : CNF.Clause Nat := [(31, false)]
private theorem step3925 {a} (h : shot23_R5Cnf.Sat a) : (c3925).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 938) <|
  TrueClauses.nil

private def c3926 : CNF.Clause Nat := [(40, false)]
private theorem step3926 {a} (h : shot23_R5Cnf.Sat a) : (c3926).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1157) <|
  TrueClauses.nil

private def c3927 : CNF.Clause Nat := [(41, false)]
private theorem step3927 {a} (h : shot23_R5Cnf.Sat a) : (c3927).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1182) <|
  TrueClauses.nil

private def c3928 : CNF.Clause Nat := [(42, false)]
private theorem step3928 {a} (h : shot23_R5Cnf.Sat a) : (c3928).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1207) <|
  TrueClauses.nil

private def c3929 : CNF.Clause Nat := [(43, false)]
private theorem step3929 {a} (h : shot23_R5Cnf.Sat a) : (c3929).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1232) <|
  TrueClauses.nil

private def c3930 : CNF.Clause Nat := [(52, false)]
private theorem step3930 {a} (h : shot23_R5Cnf.Sat a) : (c3930).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1445) <|
  TrueClauses.nil

private def c3931 : CNF.Clause Nat := [(53, false)]
private theorem step3931 {a} (h : shot23_R5Cnf.Sat a) : (c3931).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1470) <|
  TrueClauses.nil

private def c3932 : CNF.Clause Nat := [(55, false)]
private theorem step3932 {a} (h : shot23_R5Cnf.Sat a) : (c3932).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1497) <|
  TrueClauses.nil

private def c3933 : CNF.Clause Nat := [(66, false)]
private theorem step3933 {a} (h : shot23_R5Cnf.Sat a) : (c3933).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1503) <|
  TrueClauses.nil

private def c3934 : CNF.Clause Nat := [(67, false)]
private theorem step3934 {a} (h : shot23_R5Cnf.Sat a) : (c3934).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1505) <|
  TrueClauses.nil

private def c3935 : CNF.Clause Nat := [(68, false)]
private theorem step3935 {a} (h : shot23_R5Cnf.Sat a) : (c3935).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1507) <|
  TrueClauses.nil

private def c3936 : CNF.Clause Nat := [(69, false)]
private theorem step3936 {a} (h : shot23_R5Cnf.Sat a) : (c3936).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1509) <|
  TrueClauses.nil

private def c3937 : CNF.Clause Nat := [(80, false)]
private theorem step3937 {a} (h : shot23_R5Cnf.Sat a) : (c3937).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1513) <|
  TrueClauses.nil

private def c3938 : CNF.Clause Nat := [(82, false)]
private theorem step3938 {a} (h : shot23_R5Cnf.Sat a) : (c3938).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1517) <|
  TrueClauses.nil

private def c3939 : CNF.Clause Nat := [(185, false)]
private theorem step3939 {a} (h : shot23_R5Cnf.Sat a) : (c3939).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (step3610 h) <|
  TrueClauses.nil

private def c3940 : CNF.Clause Nat := [(92, false)]
private theorem step3940 {a} (h : shot23_R5Cnf.Sat a) : (c3940).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3930 h) <|
  TrueClauses.cons (step3931 h) <|
  TrueClauses.cons (step3934 h) <|
  TrueClauses.cons (step3933 h) <|
  TrueClauses.cons (step3937 h) <|
  TrueClauses.cons (step3630 h) <|
  TrueClauses.nil

private def c3941 : CNF.Clause Nat := [(91, false)]
private theorem step3941 {a} (h : shot23_R5Cnf.Sat a) : (c3941).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3934 h) <|
  TrueClauses.cons (step3726 h) <|
  TrueClauses.nil

private def c3942 : CNF.Clause Nat := [(93, true)]
private theorem step3942 {a} (h : shot23_R5Cnf.Sat a) : (c3942).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3940 h) <|
  TrueClauses.cons (step3937 h) <|
  TrueClauses.cons (step3935 h) <|
  TrueClauses.cons (step3934 h) <|
  TrueClauses.cons (step3938 h) <|
  TrueClauses.cons (step3933 h) <|
  TrueClauses.cons (step3903 h) <|
  TrueClauses.nil

private def c3943 : CNF.Clause Nat := [(240, false)]
private theorem step3943 {a} (h : shot23_R5Cnf.Sat a) : (c3943).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 93) <|
  TrueClauses.nil

private def c3944 : CNF.Clause Nat := [(79, false)]
private theorem step3944 {a} (h : shot23_R5Cnf.Sat a) : (c3944).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2085) <|
  TrueClauses.nil

private def c3945 : CNF.Clause Nat := [(94, false)]
private theorem step3945 {a} (h : shot23_R5Cnf.Sat a) : (c3945).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2392) <|
  TrueClauses.nil

private def c3946 : CNF.Clause Nat := [(95, false)]
private theorem step3946 {a} (h : shot23_R5Cnf.Sat a) : (c3946).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2394) <|
  TrueClauses.nil

private def c3947 : CNF.Clause Nat := [(103, false)]
private theorem step3947 {a} (h : shot23_R5Cnf.Sat a) : (c3947).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2398) <|
  TrueClauses.nil

private def c3948 : CNF.Clause Nat := [(104, false)]
private theorem step3948 {a} (h : shot23_R5Cnf.Sat a) : (c3948).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2400) <|
  TrueClauses.nil

private def c3949 : CNF.Clause Nat := [(105, false)]
private theorem step3949 {a} (h : shot23_R5Cnf.Sat a) : (c3949).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2402) <|
  TrueClauses.nil

private def c3950 : CNF.Clause Nat := [(106, false)]
private theorem step3950 {a} (h : shot23_R5Cnf.Sat a) : (c3950).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2404) <|
  TrueClauses.nil

private def c3951 : CNF.Clause Nat := [(114, false)]
private theorem step3951 {a} (h : shot23_R5Cnf.Sat a) : (c3951).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2408) <|
  TrueClauses.nil

private def c3952 : CNF.Clause Nat := [(115, false)]
private theorem step3952 {a} (h : shot23_R5Cnf.Sat a) : (c3952).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2410) <|
  TrueClauses.nil

private def c3953 : CNF.Clause Nat := [(116, false)]
private theorem step3953 {a} (h : shot23_R5Cnf.Sat a) : (c3953).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (inputSat h 2412) <|
  TrueClauses.nil

private def c3954 : CNF.Clause Nat := [(70, false)]
private theorem step3954 {a} (h : shot23_R5Cnf.Sat a) : (c3954).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3944 h) <|
  TrueClauses.cons (step3932 h) <|
  TrueClauses.cons (step3670 h) <|
  TrueClauses.nil

private def c3955 : CNF.Clause Nat := [(28, true)]
private theorem step3955 {a} (h : shot23_R5Cnf.Sat a) : (c3955).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3944 h) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (step3677 h) <|
  TrueClauses.nil

private def c3956 : CNF.Clause Nat := [(65, true)]
private theorem step3956 {a} (h : shot23_R5Cnf.Sat a) : (c3956).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3944 h) <|
  TrueClauses.cons (step3930 h) <|
  TrueClauses.cons (step3931 h) <|
  TrueClauses.cons (step3933 h) <|
  TrueClauses.cons (step3937 h) <|
  TrueClauses.cons (step3934 h) <|
  TrueClauses.cons (inputSat h 3420) <|
  TrueClauses.nil

private def c3957 : CNF.Clause Nat := [(83, true)]
private theorem step3957 {a} (h : shot23_R5Cnf.Sat a) : (c3957).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3946 h) <|
  TrueClauses.cons (step3936 h) <|
  TrueClauses.cons (step3945 h) <|
  TrueClauses.cons (step3935 h) <|
  TrueClauses.cons (step3938 h) <|
  TrueClauses.cons (step3861 h) <|
  TrueClauses.nil

private def c3958 : CNF.Clause Nat := [(44, true)]
private theorem step3958 {a} (h : shot23_R5Cnf.Sat a) : (c3958).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3954 h) <|
  TrueClauses.cons (step3936 h) <|
  TrueClauses.cons (step3929 h) <|
  TrueClauses.cons (step3932 h) <|
  TrueClauses.cons (step3839 h) <|
  TrueClauses.nil

private def c3959 : CNF.Clause Nat := [(175, false)]
private theorem step3959 {a} (h : shot23_R5Cnf.Sat a) : (c3959).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 28) <|
  TrueClauses.nil

private def c3960 : CNF.Clause Nat := [(8, false)]
private theorem step3960 {a} (h : shot23_R5Cnf.Sat a) : (c3960).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 358) <|
  TrueClauses.nil

private def c3961 : CNF.Clause Nat := [(9, false)]
private theorem step3961 {a} (h : shot23_R5Cnf.Sat a) : (c3961).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 382) <|
  TrueClauses.nil

private def c3962 : CNF.Clause Nat := [(17, false)]
private theorem step3962 {a} (h : shot23_R5Cnf.Sat a) : (c3962).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 575) <|
  TrueClauses.nil

private def c3963 : CNF.Clause Nat := [(18, false)]
private theorem step3963 {a} (h : shot23_R5Cnf.Sat a) : (c3963).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 598) <|
  TrueClauses.nil

private def c3964 : CNF.Clause Nat := [(19, false)]
private theorem step3964 {a} (h : shot23_R5Cnf.Sat a) : (c3964).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 623) <|
  TrueClauses.nil

private def c3965 : CNF.Clause Nat := [(27, false)]
private theorem step3965 {a} (h : shot23_R5Cnf.Sat a) : (c3965).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 819) <|
  TrueClauses.nil

private def c3966 : CNF.Clause Nat := [(38, false)]
private theorem step3966 {a} (h : shot23_R5Cnf.Sat a) : (c3966).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 847) <|
  TrueClauses.nil

private def c3967 : CNF.Clause Nat := [(39, false)]
private theorem step3967 {a} (h : shot23_R5Cnf.Sat a) : (c3967).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 849) <|
  TrueClauses.nil

private def c3968 : CNF.Clause Nat := [(51, false)]
private theorem step3968 {a} (h : shot23_R5Cnf.Sat a) : (c3968).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3955 h) <|
  TrueClauses.cons (inputSat h 857) <|
  TrueClauses.nil

private def c3969 : CNF.Clause Nat := [(212, false)]
private theorem step3969 {a} (h : shot23_R5Cnf.Sat a) : (c3969).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3956 h) <|
  TrueClauses.cons (inputSat h 65) <|
  TrueClauses.nil

private def c3970 : CNF.Clause Nat := [(50, false)]
private theorem step3970 {a} (h : shot23_R5Cnf.Sat a) : (c3970).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3956 h) <|
  TrueClauses.cons (inputSat h 1409) <|
  TrueClauses.nil

private def c3971 : CNF.Clause Nat := [(63, false)]
private theorem step3971 {a} (h : shot23_R5Cnf.Sat a) : (c3971).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3956 h) <|
  TrueClauses.cons (inputSat h 1722) <|
  TrueClauses.nil

private def c3972 : CNF.Clause Nat := [(64, false)]
private theorem step3972 {a} (h : shot23_R5Cnf.Sat a) : (c3972).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3956 h) <|
  TrueClauses.cons (inputSat h 1734) <|
  TrueClauses.nil

private def c3973 : CNF.Clause Nat := [(77, false)]
private theorem step3973 {a} (h : shot23_R5Cnf.Sat a) : (c3973).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3956 h) <|
  TrueClauses.cons (inputSat h 1758) <|
  TrueClauses.nil

private def c3974 : CNF.Clause Nat := [(78, false)]
private theorem step3974 {a} (h : shot23_R5Cnf.Sat a) : (c3974).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3956 h) <|
  TrueClauses.cons (inputSat h 1760) <|
  TrueClauses.nil

private def c3975 : CNF.Clause Nat := [(90, false)]
private theorem step3975 {a} (h : shot23_R5Cnf.Sat a) : (c3975).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3956 h) <|
  TrueClauses.cons (inputSat h 1767) <|
  TrueClauses.nil

private def c3976 : CNF.Clause Nat := [(230, false)]
private theorem step3976 {a} (h : shot23_R5Cnf.Sat a) : (c3976).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3957 h) <|
  TrueClauses.cons (inputSat h 83) <|
  TrueClauses.nil

private def c3977 : CNF.Clause Nat := [(71, false)]
private theorem step3977 {a} (h : shot23_R5Cnf.Sat a) : (c3977).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3957 h) <|
  TrueClauses.cons (inputSat h 1918) <|
  TrueClauses.nil

private def c3978 : CNF.Clause Nat := [(84, false)]
private theorem step3978 {a} (h : shot23_R5Cnf.Sat a) : (c3978).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3957 h) <|
  TrueClauses.cons (inputSat h 2179) <|
  TrueClauses.nil

private def c3979 : CNF.Clause Nat := [(85, false)]
private theorem step3979 {a} (h : shot23_R5Cnf.Sat a) : (c3979).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3957 h) <|
  TrueClauses.cons (inputSat h 2181) <|
  TrueClauses.nil

private def c3980 : CNF.Clause Nat := [(97, false)]
private theorem step3980 {a} (h : shot23_R5Cnf.Sat a) : (c3980).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3957 h) <|
  TrueClauses.cons (inputSat h 2191) <|
  TrueClauses.nil

private def c3981 : CNF.Clause Nat := [(107, false)]
private theorem step3981 {a} (h : shot23_R5Cnf.Sat a) : (c3981).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3957 h) <|
  TrueClauses.cons (inputSat h 2197) <|
  TrueClauses.nil

private def c3982 : CNF.Clause Nat := [(108, false)]
private theorem step3982 {a} (h : shot23_R5Cnf.Sat a) : (c3982).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3957 h) <|
  TrueClauses.cons (inputSat h 2199) <|
  TrueClauses.nil

private def c3983 : CNF.Clause Nat := [(21, false)]
private theorem step3983 {a} (h : shot23_R5Cnf.Sat a) : (c3983).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 691) <|
  TrueClauses.nil

private def c3984 : CNF.Clause Nat := [(22, false)]
private theorem step3984 {a} (h : shot23_R5Cnf.Sat a) : (c3984).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 716) <|
  TrueClauses.nil

private def c3985 : CNF.Clause Nat := [(23, false)]
private theorem step3985 {a} (h : shot23_R5Cnf.Sat a) : (c3985).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 741) <|
  TrueClauses.nil

private def c3986 : CNF.Clause Nat := [(32, false)]
private theorem step3986 {a} (h : shot23_R5Cnf.Sat a) : (c3986).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 959) <|
  TrueClauses.nil

private def c3987 : CNF.Clause Nat := [(33, false)]
private theorem step3987 {a} (h : shot23_R5Cnf.Sat a) : (c3987).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 984) <|
  TrueClauses.nil

private def c3988 : CNF.Clause Nat := [(34, false)]
private theorem step3988 {a} (h : shot23_R5Cnf.Sat a) : (c3988).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 1009) <|
  TrueClauses.nil

private def c3989 : CNF.Clause Nat := [(45, false)]
private theorem step3989 {a} (h : shot23_R5Cnf.Sat a) : (c3989).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 1253) <|
  TrueClauses.nil

private def c3990 : CNF.Clause Nat := [(46, false)]
private theorem step3990 {a} (h : shot23_R5Cnf.Sat a) : (c3990).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 1255) <|
  TrueClauses.nil

private def c3991 : CNF.Clause Nat := [(58, false)]
private theorem step3991 {a} (h : shot23_R5Cnf.Sat a) : (c3991).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3958 h) <|
  TrueClauses.cons (inputSat h 1265) <|
  TrueClauses.nil

private def c3992 : CNF.Clause Nat := [(20, true)]
private theorem step3992 {a} (h : shot23_R5Cnf.Sat a) : (c3992).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3964 h) <|
  TrueClauses.cons (step3925 h) <|
  TrueClauses.cons (step3923 h) <|
  TrueClauses.cons (step3924 h) <|
  TrueClauses.cons (step3927 h) <|
  TrueClauses.cons (step3928 h) <|
  TrueClauses.cons (inputSat h 3366) <|
  TrueClauses.nil

private def c3993 : CNF.Clause Nat := [(102, true)]
private theorem step3993 {a} (h : shot23_R5Cnf.Sat a) : (c3993).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3975 h) <|
  TrueClauses.cons (step3944 h) <|
  TrueClauses.cons (step3941 h) <|
  TrueClauses.cons (step3940 h) <|
  TrueClauses.cons (step3947 h) <|
  TrueClauses.cons (step3974 h) <|
  TrueClauses.cons (inputSat h 3458) <|
  TrueClauses.nil

private def c3994 : CNF.Clause Nat := [(72, true)]
private theorem step3994 {a} (h : shot23_R5Cnf.Sat a) : (c3994).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3979 h) <|
  TrueClauses.cons (step3977 h) <|
  TrueClauses.cons (step3978 h) <|
  TrueClauses.cons (step3954 h) <|
  TrueClauses.cons (step3991 h) <|
  TrueClauses.cons (step3854 h) <|
  TrueClauses.nil

private def c3995 : CNF.Clause Nat := [(124, true)]
private theorem step3995 {a} (h : shot23_R5Cnf.Sat a) : (c3995).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3981 h) <|
  TrueClauses.cons (step3942 h) <|
  TrueClauses.cons (step3631 h) <|
  TrueClauses.nil

private def c3996 : CNF.Clause Nat := [(117, true)]
private theorem step3996 {a} (h : shot23_R5Cnf.Sat a) : (c3996).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3981 h) <|
  TrueClauses.cons (step3949 h) <|
  TrueClauses.cons (step3945 h) <|
  TrueClauses.cons (step3953 h) <|
  TrueClauses.cons (step3950 h) <|
  TrueClauses.cons (step3946 h) <|
  TrueClauses.cons (inputSat h 3482) <|
  TrueClauses.nil

private def c3997 : CNF.Clause Nat := [(167, false)]
private theorem step3997 {a} (h : shot23_R5Cnf.Sat a) : (c3997).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3992 h) <|
  TrueClauses.cons (inputSat h 20) <|
  TrueClauses.nil

private def c3998 : CNF.Clause Nat := [(1, false)]
private theorem step3998 {a} (h : shot23_R5Cnf.Sat a) : (c3998).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3992 h) <|
  TrueClauses.cons (inputSat h 189) <|
  TrueClauses.nil

private def c3999 : CNF.Clause Nat := [(2, false)]
private theorem step3999 {a} (h : shot23_R5Cnf.Sat a) : (c3999).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3992 h) <|
  TrueClauses.cons (inputSat h 214) <|
  TrueClauses.nil

private def c4000 : CNF.Clause Nat := [(3, false)]
private theorem step4000 {a} (h : shot23_R5Cnf.Sat a) : (c4000).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3992 h) <|
  TrueClauses.cons (inputSat h 239) <|
  TrueClauses.nil

private def c4001 : CNF.Clause Nat := [(10, false)]
private theorem step4001 {a} (h : shot23_R5Cnf.Sat a) : (c4001).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3992 h) <|
  TrueClauses.cons (inputSat h 403) <|
  TrueClauses.nil

private def c4002 : CNF.Clause Nat := [(11, false)]
private theorem step4002 {a} (h : shot23_R5Cnf.Sat a) : (c4002).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3992 h) <|
  TrueClauses.cons (inputSat h 428) <|
  TrueClauses.nil

private def c4003 : CNF.Clause Nat := [(12, false)]
private theorem step4003 {a} (h : shot23_R5Cnf.Sat a) : (c4003).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3992 h) <|
  TrueClauses.cons (inputSat h 453) <|
  TrueClauses.nil

private def c4004 : CNF.Clause Nat := [(249, false)]
private theorem step4004 {a} (h : shot23_R5Cnf.Sat a) : (c4004).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3993 h) <|
  TrueClauses.cons (inputSat h 102) <|
  TrueClauses.nil

private def c4005 : CNF.Clause Nat := [(113, false)]
private theorem step4005 {a} (h : shot23_R5Cnf.Sat a) : (c4005).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3993 h) <|
  TrueClauses.cons (inputSat h 2607) <|
  TrueClauses.nil

private def c4006 : CNF.Clause Nat := [(123, false)]
private theorem step4006 {a} (h : shot23_R5Cnf.Sat a) : (c4006).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3993 h) <|
  TrueClauses.cons (inputSat h 2612) <|
  TrueClauses.nil

private def c4007 : CNF.Clause Nat := [(219, false)]
private theorem step4007 {a} (h : shot23_R5Cnf.Sat a) : (c4007).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 72) <|
  TrueClauses.nil

private def c4008 : CNF.Clause Nat := [(47, false)]
private theorem step4008 {a} (h : shot23_R5Cnf.Sat a) : (c4008).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1349) <|
  TrueClauses.nil

private def c4009 : CNF.Clause Nat := [(59, false)]
private theorem step4009 {a} (h : shot23_R5Cnf.Sat a) : (c4009).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1640) <|
  TrueClauses.nil

private def c4010 : CNF.Clause Nat := [(60, false)]
private theorem step4010 {a} (h : shot23_R5Cnf.Sat a) : (c4010).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1664) <|
  TrueClauses.nil

private def c4011 : CNF.Clause Nat := [(73, false)]
private theorem step4011 {a} (h : shot23_R5Cnf.Sat a) : (c4011).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1939) <|
  TrueClauses.nil

private def c4012 : CNF.Clause Nat := [(74, false)]
private theorem step4012 {a} (h : shot23_R5Cnf.Sat a) : (c4012).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1941) <|
  TrueClauses.nil

private def c4013 : CNF.Clause Nat := [(86, false)]
private theorem step4013 {a} (h : shot23_R5Cnf.Sat a) : (c4013).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1949) <|
  TrueClauses.nil

private def c4014 : CNF.Clause Nat := [(87, false)]
private theorem step4014 {a} (h : shot23_R5Cnf.Sat a) : (c4014).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1951) <|
  TrueClauses.nil

private def c4015 : CNF.Clause Nat := [(98, false)]
private theorem step4015 {a} (h : shot23_R5Cnf.Sat a) : (c4015).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1957) <|
  TrueClauses.nil

private def c4016 : CNF.Clause Nat := [(99, false)]
private theorem step4016 {a} (h : shot23_R5Cnf.Sat a) : (c4016).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3994 h) <|
  TrueClauses.cons (inputSat h 1959) <|
  TrueClauses.nil

private def c4017 : CNF.Clause Nat := [(271, false)]
private theorem step4017 {a} (h : shot23_R5Cnf.Sat a) : (c4017).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 124) <|
  TrueClauses.nil

private def c4018 : CNF.Clause Nat := [(125, false)]
private theorem step4018 {a} (h : shot23_R5Cnf.Sat a) : (c4018).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 3068) <|
  TrueClauses.nil

private def c4019 : CNF.Clause Nat := [(126, false)]
private theorem step4019 {a} (h : shot23_R5Cnf.Sat a) : (c4019).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 3070) <|
  TrueClauses.nil

private def c4020 : CNF.Clause Nat := [(132, false)]
private theorem step4020 {a} (h : shot23_R5Cnf.Sat a) : (c4020).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 3073) <|
  TrueClauses.nil

private def c4021 : CNF.Clause Nat := [(133, false)]
private theorem step4021 {a} (h : shot23_R5Cnf.Sat a) : (c4021).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 3075) <|
  TrueClauses.nil

private def c4022 : CNF.Clause Nat := [(134, false)]
private theorem step4022 {a} (h : shot23_R5Cnf.Sat a) : (c4022).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 3077) <|
  TrueClauses.nil

private def c4023 : CNF.Clause Nat := [(140, false)]
private theorem step4023 {a} (h : shot23_R5Cnf.Sat a) : (c4023).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 3080) <|
  TrueClauses.nil

private def c4024 : CNF.Clause Nat := [(141, false)]
private theorem step4024 {a} (h : shot23_R5Cnf.Sat a) : (c4024).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3995 h) <|
  TrueClauses.cons (inputSat h 3082) <|
  TrueClauses.nil

private def c4025 : CNF.Clause Nat := [(264, false)]
private theorem step4025 {a} (h : shot23_R5Cnf.Sat a) : (c4025).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3996 h) <|
  TrueClauses.cons (inputSat h 117) <|
  TrueClauses.nil

private def c4026 : CNF.Clause Nat := [(118, false)]
private theorem step4026 {a} (h : shot23_R5Cnf.Sat a) : (c4026).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3996 h) <|
  TrueClauses.cons (inputSat h 2926) <|
  TrueClauses.nil

private def c4027 : CNF.Clause Nat := [(119, false)]
private theorem step4027 {a} (h : shot23_R5Cnf.Sat a) : (c4027).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3996 h) <|
  TrueClauses.cons (inputSat h 2928) <|
  TrueClauses.nil

private def c4028 : CNF.Clause Nat := [(127, false)]
private theorem step4028 {a} (h : shot23_R5Cnf.Sat a) : (c4028).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3996 h) <|
  TrueClauses.cons (inputSat h 2936) <|
  TrueClauses.nil

private def c4029 : CNF.Clause Nat := [(128, false)]
private theorem step4029 {a} (h : shot23_R5Cnf.Sat a) : (c4029).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3996 h) <|
  TrueClauses.cons (inputSat h 2938) <|
  TrueClauses.nil

private def c4030 : CNF.Clause Nat := [(135, false)]
private theorem step4030 {a} (h : shot23_R5Cnf.Sat a) : (c4030).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3996 h) <|
  TrueClauses.cons (inputSat h 2944) <|
  TrueClauses.nil

private def c4031 : CNF.Clause Nat := [(136, false)]
private theorem step4031 {a} (h : shot23_R5Cnf.Sat a) : (c4031).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3996 h) <|
  TrueClauses.cons (inputSat h 2946) <|
  TrueClauses.nil

private def c4032 : CNF.Clause Nat := [(0, true)]
private theorem step4032 {a} (h : shot23_R5Cnf.Sat a) : (c4032).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4001 h) <|
  TrueClauses.cons (step3964 h) <|
  TrueClauses.cons (step3960 h) <|
  TrueClauses.cons (step3998 h) <|
  TrueClauses.cons (step3961 h) <|
  TrueClauses.cons (step3963 h) <|
  TrueClauses.cons (inputSat h 3336) <|
  TrueClauses.nil

private def c4033 : CNF.Clause Nat := [(13, true)]
private theorem step4033 {a} (h : shot23_R5Cnf.Sat a) : (c4033).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4003 h) <|
  TrueClauses.cons (step3986 h) <|
  TrueClauses.cons (step3983 h) <|
  TrueClauses.cons (step3985 h) <|
  TrueClauses.cons (step3984 h) <|
  TrueClauses.cons (step3987 h) <|
  TrueClauses.cons (inputSat h 3356) <|
  TrueClauses.nil

private def c4034 : CNF.Clause Nat := [(35, true)]
private theorem step4034 {a} (h : shot23_R5Cnf.Sat a) : (c4034).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4008 h) <|
  TrueClauses.cons (step3990 h) <|
  TrueClauses.cons (step4009 h) <|
  TrueClauses.cons (step3989 h) <|
  TrueClauses.cons (step3988 h) <|
  TrueClauses.cons (step3991 h) <|
  TrueClauses.cons (inputSat h 3392) <|
  TrueClauses.nil

private def c4035 : CNF.Clause Nat := [(109, true)]
private theorem step4035 {a} (h : shot23_R5Cnf.Sat a) : (c4035).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4015 h) <|
  TrueClauses.cons (step3980 h) <|
  TrueClauses.cons (step3978 h) <|
  TrueClauses.cons (step3982 h) <|
  TrueClauses.cons (step3979 h) <|
  TrueClauses.cons (step3875 h) <|
  TrueClauses.nil

private def c4036 : CNF.Clause Nat := [(145, false)]
private theorem step4036 {a} (h : shot23_R5Cnf.Sat a) : (c4036).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4028 h) <|
  TrueClauses.cons (step4027 h) <|
  TrueClauses.cons (step3522 h) <|
  TrueClauses.nil

private def c4037 : CNF.Clause Nat := [(147, false)]
private theorem step4037 {a} (h : shot23_R5Cnf.Sat a) : (c4037).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4032 h) <|
  TrueClauses.cons (inputSat h 0) <|
  TrueClauses.nil

private def c4038 : CNF.Clause Nat := [(160, false)]
private theorem step4038 {a} (h : shot23_R5Cnf.Sat a) : (c4038).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4033 h) <|
  TrueClauses.cons (inputSat h 13) <|
  TrueClauses.nil

private def c4039 : CNF.Clause Nat := [(4, false)]
private theorem step4039 {a} (h : shot23_R5Cnf.Sat a) : (c4039).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4033 h) <|
  TrueClauses.cons (inputSat h 260) <|
  TrueClauses.nil

private def c4040 : CNF.Clause Nat := [(5, false)]
private theorem step4040 {a} (h : shot23_R5Cnf.Sat a) : (c4040).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4033 h) <|
  TrueClauses.cons (inputSat h 284) <|
  TrueClauses.nil

private def c4041 : CNF.Clause Nat := [(6, false)]
private theorem step4041 {a} (h : shot23_R5Cnf.Sat a) : (c4041).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4033 h) <|
  TrueClauses.cons (inputSat h 306) <|
  TrueClauses.nil

private def c4042 : CNF.Clause Nat := [(14, false)]
private theorem step4042 {a} (h : shot23_R5Cnf.Sat a) : (c4042).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4033 h) <|
  TrueClauses.cons (inputSat h 474) <|
  TrueClauses.nil

private def c4043 : CNF.Clause Nat := [(15, false)]
private theorem step4043 {a} (h : shot23_R5Cnf.Sat a) : (c4043).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4033 h) <|
  TrueClauses.cons (inputSat h 476) <|
  TrueClauses.nil

private def c4044 : CNF.Clause Nat := [(24, false)]
private theorem step4044 {a} (h : shot23_R5Cnf.Sat a) : (c4044).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4033 h) <|
  TrueClauses.cons (inputSat h 486) <|
  TrueClauses.nil

private def c4045 : CNF.Clause Nat := [(182, false)]
private theorem step4045 {a} (h : shot23_R5Cnf.Sat a) : (c4045).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4034 h) <|
  TrueClauses.cons (inputSat h 35) <|
  TrueClauses.nil

private def c4046 : CNF.Clause Nat := [(16, false)]
private theorem step4046 {a} (h : shot23_R5Cnf.Sat a) : (c4046).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4034 h) <|
  TrueClauses.cons (inputSat h 558) <|
  TrueClauses.nil

private def c4047 : CNF.Clause Nat := [(25, false)]
private theorem step4047 {a} (h : shot23_R5Cnf.Sat a) : (c4047).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4034 h) <|
  TrueClauses.cons (inputSat h 783) <|
  TrueClauses.nil

private def c4048 : CNF.Clause Nat := [(26, false)]
private theorem step4048 {a} (h : shot23_R5Cnf.Sat a) : (c4048).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4034 h) <|
  TrueClauses.cons (inputSat h 802) <|
  TrueClauses.nil

private def c4049 : CNF.Clause Nat := [(36, false)]
private theorem step4049 {a} (h : shot23_R5Cnf.Sat a) : (c4049).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4034 h) <|
  TrueClauses.cons (inputSat h 1030) <|
  TrueClauses.nil

private def c4050 : CNF.Clause Nat := [(37, false)]
private theorem step4050 {a} (h : shot23_R5Cnf.Sat a) : (c4050).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4034 h) <|
  TrueClauses.cons (inputSat h 1032) <|
  TrueClauses.nil

private def c4051 : CNF.Clause Nat := [(48, false)]
private theorem step4051 {a} (h : shot23_R5Cnf.Sat a) : (c4051).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4034 h) <|
  TrueClauses.cons (inputSat h 1041) <|
  TrueClauses.nil

private def c4052 : CNF.Clause Nat := [(256, false)]
private theorem step4052 {a} (h : shot23_R5Cnf.Sat a) : (c4052).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4035 h) <|
  TrueClauses.cons (inputSat h 109) <|
  TrueClauses.nil

private def c4053 : CNF.Clause Nat := [(110, false)]
private theorem step4053 {a} (h : shot23_R5Cnf.Sat a) : (c4053).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4035 h) <|
  TrueClauses.cons (inputSat h 2767) <|
  TrueClauses.nil

private def c4054 : CNF.Clause Nat := [(111, false)]
private theorem step4054 {a} (h : shot23_R5Cnf.Sat a) : (c4054).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4035 h) <|
  TrueClauses.cons (inputSat h 2769) <|
  TrueClauses.nil

private def c4055 : CNF.Clause Nat := [(120, false)]
private theorem step4055 {a} (h : shot23_R5Cnf.Sat a) : (c4055).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4035 h) <|
  TrueClauses.cons (inputSat h 2777) <|
  TrueClauses.nil

private def c4056 : CNF.Clause Nat := [(121, false)]
private theorem step4056 {a} (h : shot23_R5Cnf.Sat a) : (c4056).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4035 h) <|
  TrueClauses.cons (inputSat h 2779) <|
  TrueClauses.nil

private def c4057 : CNF.Clause Nat := [(129, false)]
private theorem step4057 {a} (h : shot23_R5Cnf.Sat a) : (c4057).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4035 h) <|
  TrueClauses.cons (inputSat h 2785) <|
  TrueClauses.nil

private def c4058 : CNF.Clause Nat := [(130, false)]
private theorem step4058 {a} (h : shot23_R5Cnf.Sat a) : (c4058).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4035 h) <|
  TrueClauses.cons (inputSat h 2787) <|
  TrueClauses.nil

private def c4059 : CNF.Clause Nat := [(61, true)]
private theorem step4059 {a} (h : shot23_R5Cnf.Sat a) : (c4059).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4051 h) <|
  TrueClauses.cons (step4009 h) <|
  TrueClauses.cons (step4010 h) <|
  TrueClauses.cons (step4008 h) <|
  TrueClauses.cons (step4011 h) <|
  TrueClauses.cons (step4012 h) <|
  TrueClauses.cons (inputSat h 3414) <|
  TrueClauses.nil

private def c4060 : CNF.Clause Nat := [(100, true)]
private theorem step4060 {a} (h : shot23_R5Cnf.Sat a) : (c4060).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4054 h) <|
  TrueClauses.cons (step4015 h) <|
  TrueClauses.cons (step4016 h) <|
  TrueClauses.cons (step4053 h) <|
  TrueClauses.cons (step4014 h) <|
  TrueClauses.cons (step4013 h) <|
  TrueClauses.cons (inputSat h 3474) <|
  TrueClauses.nil

private def c4061 : CNF.Clause Nat := [(137, true)]
private theorem step4061 {a} (h : shot23_R5Cnf.Sat a) : (c4061).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4057 h) <|
  TrueClauses.cons (step4028 h) <|
  TrueClauses.cons (step4029 h) <|
  TrueClauses.cons (step4031 h) <|
  TrueClauses.cons (step4027 h) <|
  TrueClauses.cons (step4026 h) <|
  TrueClauses.cons (inputSat h 3514) <|
  TrueClauses.nil

private def c4062 : CNF.Clause Nat := [(208, false)]
private theorem step4062 {a} (h : shot23_R5Cnf.Sat a) : (c4062).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4059 h) <|
  TrueClauses.cons (inputSat h 61) <|
  TrueClauses.nil

private def c4063 : CNF.Clause Nat := [(49, false)]
private theorem step4063 {a} (h : shot23_R5Cnf.Sat a) : (c4063).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4059 h) <|
  TrueClauses.cons (inputSat h 1386) <|
  TrueClauses.nil

private def c4064 : CNF.Clause Nat := [(62, false)]
private theorem step4064 {a} (h : shot23_R5Cnf.Sat a) : (c4064).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4059 h) <|
  TrueClauses.cons (inputSat h 1685) <|
  TrueClauses.nil

private def c4065 : CNF.Clause Nat := [(75, false)]
private theorem step4065 {a} (h : shot23_R5Cnf.Sat a) : (c4065).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4059 h) <|
  TrueClauses.cons (inputSat h 1692) <|
  TrueClauses.nil

private def c4066 : CNF.Clause Nat := [(76, false)]
private theorem step4066 {a} (h : shot23_R5Cnf.Sat a) : (c4066).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4059 h) <|
  TrueClauses.cons (inputSat h 1694) <|
  TrueClauses.nil

private def c4067 : CNF.Clause Nat := [(88, false)]
private theorem step4067 {a} (h : shot23_R5Cnf.Sat a) : (c4067).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4059 h) <|
  TrueClauses.cons (inputSat h 1699) <|
  TrueClauses.nil

private def c4068 : CNF.Clause Nat := [(89, false)]
private theorem step4068 {a} (h : shot23_R5Cnf.Sat a) : (c4068).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4059 h) <|
  TrueClauses.cons (inputSat h 1701) <|
  TrueClauses.nil

private def c4069 : CNF.Clause Nat := [(247, false)]
private theorem step4069 {a} (h : shot23_R5Cnf.Sat a) : (c4069).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4060 h) <|
  TrueClauses.cons (inputSat h 100) <|
  TrueClauses.nil

private def c4070 : CNF.Clause Nat := [(101, false)]
private theorem step4070 {a} (h : shot23_R5Cnf.Sat a) : (c4070).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4060 h) <|
  TrueClauses.cons (inputSat h 2577) <|
  TrueClauses.nil

private def c4071 : CNF.Clause Nat := [(112, false)]
private theorem step4071 {a} (h : shot23_R5Cnf.Sat a) : (c4071).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4060 h) <|
  TrueClauses.cons (inputSat h 2584) <|
  TrueClauses.nil

private def c4072 : CNF.Clause Nat := [(122, false)]
private theorem step4072 {a} (h : shot23_R5Cnf.Sat a) : (c4072).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4060 h) <|
  TrueClauses.cons (inputSat h 2589) <|
  TrueClauses.nil

private def c4073 : CNF.Clause Nat := [(284, false)]
private theorem step4073 {a} (h : shot23_R5Cnf.Sat a) : (c4073).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4061 h) <|
  TrueClauses.cons (inputSat h 137) <|
  TrueClauses.nil

private def c4074 : CNF.Clause Nat := [(138, false)]
private theorem step4074 {a} (h : shot23_R5Cnf.Sat a) : (c4074).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4061 h) <|
  TrueClauses.cons (inputSat h 3283) <|
  TrueClauses.nil

private def c4075 : CNF.Clause Nat := [(139, false)]
private theorem step4075 {a} (h : shot23_R5Cnf.Sat a) : (c4075).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4061 h) <|
  TrueClauses.cons (inputSat h 3285) <|
  TrueClauses.nil

private def c4076 : CNF.Clause Nat := [(143, false)]
private theorem step4076 {a} (h : shot23_R5Cnf.Sat a) : (c4076).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4061 h) <|
  TrueClauses.cons (inputSat h 3288) <|
  TrueClauses.nil

private def c4077 : CNF.Clause Nat := [(144, false)]
private theorem step4077 {a} (h : shot23_R5Cnf.Sat a) : (c4077).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4061 h) <|
  TrueClauses.cons (inputSat h 3290) <|
  TrueClauses.nil

private def c4078 : CNF.Clause Nat := [(146, false)]
private theorem step4078 {a} (h : shot23_R5Cnf.Sat a) : (c4078).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4061 h) <|
  TrueClauses.cons (inputSat h 3294) <|
  TrueClauses.nil

private def c4079 : CNF.Clause Nat := [(200, false), (227, true)]
private theorem step4079 {a} (h : shot23_R5Cnf.Sat a) : (c4079).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3943 h) <|
  TrueClauses.cons (step3976 h) <|
  TrueClauses.cons (step3922 h) <|
  TrueClauses.cons (inputSat h 912) <|
  TrueClauses.cons (inputSat h 937) <|
  TrueClauses.cons (inputSat h 1181) <|
  TrueClauses.cons (inputSat h 1206) <|
  TrueClauses.cons (inputSat h 1231) <|
  TrueClauses.cons (inputSat h 1473) <|
  TrueClauses.cons (inputSat h 1474) <|
  TrueClauses.cons (inputSat h 1479) <|
  TrueClauses.cons (inputSat h 1481) <|
  TrueClauses.cons (inputSat h 1483) <|
  TrueClauses.cons (inputSat h 1484) <|
  TrueClauses.cons (inputSat h 1494) <|
  TrueClauses.cons (inputSat h 1496) <|
  TrueClauses.cons (step3827 h) <|
  TrueClauses.cons (step3904 h) <|
  TrueClauses.cons (inputSat h 974) <|
  TrueClauses.cons (step3588 h) <|
  TrueClauses.nil

private def c4080 : CNF.Clause Nat := [(214, false)]
private theorem step4080 {a} (h : shot23_R5Cnf.Sat a) : (c4080).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (inputSat h 1825) <|
  TrueClauses.cons (step3900 h) <|
  TrueClauses.nil

private def c4081 : CNF.Clause Nat := [(215, false)]
private theorem step4081 {a} (h : shot23_R5Cnf.Sat a) : (c4081).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4080 h) <|
  TrueClauses.cons (step3997 h) <|
  TrueClauses.cons (step3959 h) <|
  TrueClauses.cons (step3922 h) <|
  TrueClauses.cons (step3639 h) <|
  TrueClauses.nil

private def c4082 : CNF.Clause Nat := [(227, false)]
private theorem step4082 {a} (h : shot23_R5Cnf.Sat a) : (c4082).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step3921 h) <|
  TrueClauses.cons (step3810 h) <|
  TrueClauses.nil

private def c4083 : CNF.Clause Nat := [(200, true)]
private theorem step4083 {a} (h : shot23_R5Cnf.Sat a) : (c4083).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4081 h) <|
  TrueClauses.cons (step3922 h) <|
  TrueClauses.cons (step4080 h) <|
  TrueClauses.cons (step3812 h) <|
  TrueClauses.nil

private def c4084 : CNF.Clause Nat := []
private theorem step4084 {a} (h : shot23_R5Cnf.Sat a) : (c4084).eval a = true :=
  rup_sound (by rfl) <|
  TrueClauses.cons (step4083 h) <|
  TrueClauses.cons (step4082 h) <|
  TrueClauses.cons (step4079 h) <|
  TrueClauses.nil

theorem shot23_R5_cnf_unsat : shot23_R5Cnf.Unsat := by
  intro a
  apply eq_false_of_ne_true
  intro h
  exact Bool.noConfusion (step4084 h)

end TriangularPackingCerts
