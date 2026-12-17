import Canteen.Blueprints.All

/-!
# Tests: blueprints
-/

namespace Canteen.Tests.Blueprint

open Lean Canteen Canteen.Blueprint

/-! ## Structure -/

-- Every published blueprint is well formed.
#guard Canteen.Blueprints.all.all fun (_, bp) => bp.problems.isEmpty

def toy : Blueprint where
  title := "Toy"
  sections := [
    { heading := "S", nodes := [
      { id := "A", kind := .fact, title := "a", statement := "a" },
      { id := "B", kind := .step, title := "b", statement := "b", uses := ["A", "C"] },
      { id := "A", kind := .step, title := "a again", statement := "a", uses := ["Z"] },
      { id := "C", kind := .step, title := "c", statement := "c", uses := ["B"] } ] } ]

#guard toy.problems ==
  ["B uses C, which comes later", "duplicate id A", "A uses unknown Z"]

def chain : Blueprint where
  title := "Chain"
  sections := [
    { heading := "S", nodes := [
      { id := "F", kind := .fact, title := "f", statement := "f" },
      { id := "J", kind := .judgment, title := "j", statement := "j" },
      { id := "X", kind := .step, title := "x", statement := "x", uses := ["F"] },
      { id := "Y", kind := .step, title := "y", statement := "y", uses := ["X", "J"] },
      { id := "Z", kind := .step, title := "z", statement := "z", uses := ["Y", "F"] } ] } ]

#guard chain.problems.isEmpty
#guard chain.restsOn "Z" == ["Y", "X", "F", "J"]
#guard chain.restsOn "F" == []

/-! ## Status, computed from Lean -/

/-- info: L0: proven
L1: proven
L2: encoded
L3: encoded
F1: fact
F2: fact
F3: fact
F4: fact
F5: fact
F6: fact
J-ID: judgment call
A0: proven
A1: proven
A2: proven
A3: proven
A4: proven
A5: proven
A6: proven
A7: proven
A8: proven
C1: proven
C2: proven
K: proven -/
#guard_msgs in
#eval show CoreM Unit from do
  IO.println (← statusTable Canteen.Blueprints.SpouseRepurchase.memo)

/-- info: P0: encoded
Pa: encoded
Pb: encoded
Pc: encoded
Pd: encoded
Pe: encoded
Pf: encoded
Pg: encoded
Ph: encoded
Pi: encoded
Pj: encoded
Pa+: encoded
D: encoded
E: proven
S: proven
L1: proven
L2: proven
L3: proven
L4: proven
L5: proven
L6: proven
L7: proven
L8: proven
L9: proven
L10: proven
L11: proven
L12: proven
L13: proven
L14: proven
G0: encoded
G1: encoded
GS: proven
G2: proven
PUP: encoded
G3: proven
G4: proven
G5: proven
R1: proven
R3: proven
R4: proven
R7: proven
R10: proven
R5: proven
R6: proven
R8: proven
R9: proven
R12: proven
R13: proven
R14: proven
R15: proven
R16: proven
R17: proven
R18: proven
R19: proven
R20: proven
R21: proven
R22: proven
R23: proven
R24: proven
R25: proven
R26: proven
R27: proven
R28: proven
R29: proven
R30: proven
R31: proven
R32: proven
R33: proven
R34: proven
R36: proven
R37: proven
R38: proven
R39: proven
R40: proven
R41: proven
R42: proven
R43: proven
R44: proven
R45: proven
R46: proven
R47: proven
R49: proven
R50: proven
R51: proven
R52: proven
R53: proven
R54: proven
R55: proven
R56: proven
R57: proven
R58: proven
R59: proven
R60: proven
R61: proven
R62: proven
R63: proven
R64: proven
R65: proven
R66: proven
R67: proven
R68: proven
R69: proven
R71: proven
R72: proven
R73: proven
R74: proven
R75: proven
R76: proven
R77: proven
R78: proven
R79: proven
R80: proven
R81: proven
R82: proven
R83: proven
R85: proven
R84: proven
R86: proven
R88: proven
R89: proven
R90: proven
R91: proven
R92: proven
R93: proven
R95: proven
R96: proven
R97: proven
R98: proven
R99: proven
R100: proven
R101: proven
R102: proven
R103: proven
R104: proven
R105: proven
R106: proven
R107: proven
R108: proven
R109: proven
R110: proven
R111: proven
R112: proven
R113: proven
R114: proven
R115: proven
R116: proven
R117: proven
R118: proven
R119: proven
R120: proven
R121: proven
R122: proven
R123: proven
R124: proven
R125: proven
R126: proven
R127: proven
R128: proven
R129: proven
R130: proven
R131: proven
R132: proven
R133: proven
R134: proven
R135: proven
R136: proven
R137: proven
R138: proven
R139: proven
R140: proven
R141: proven
R142: proven
R143: proven
R144: proven
R145: proven
R146: proven
R147: proven
R148: proven
R149: proven
R150: proven
R151: proven
R152: proven
R153: proven
R154: proven
R155: proven
R156: proven
R157: proven
R158: proven
R159: proven
R160: proven
R161: proven
R162: proven
R163: proven
R164: proven
R165: proven
R166: proven
R167: proven
R168: proven
R169: proven
R170: proven
R171: proven
R172: proven
R173: proven
R174: proven
R175: proven
R176: proven
R177: proven
R178: proven
R179: proven
R180: proven
R181: proven
R182: proven
R183: proven
R184: proven
R185: proven
R186: proven
R187: proven
R188: proven
R189: proven
R190: proven
R191: proven
R192: proven
R193: proven
R194: proven
R195: proven
R196: proven
R197: proven
R198: proven
R199: proven
R200: proven
R201: proven
R202: proven
R203: proven
R204: proven
R205: proven
R206: proven
R207: proven
R208: proven
R209: proven
R210: proven
R211: proven
R212: proven
R213: proven
R214: proven
R215: proven
R216: proven
R217: proven
R218: proven
R219: proven
R220: proven
R221: proven
R222: proven
R223: proven
R224: proven
R225: proven
R226: proven
R227: proven
R228: proven
R229: proven
R230: proven
R231: proven
R232: proven
R233: proven
R234: proven
R235: proven
R236: proven
R237: proven
R238: proven
R239: proven
R240: proven
R241: proven
R242: proven
R243: proven
R244: proven
R245: proven
R246: proven
R247: proven
R248: proven
R249: proven
R250: proven
R251: proven
R252: proven
R253: proven
R254: proven
R255: proven
R256: proven
R257: proven
R258: proven
R259: proven
R260: proven
R261: proven
R262: proven
R263: proven
R264: proven
R265: proven
R266: proven
R267: proven
R268: proven
R269: proven
R270: proven
R271: proven
R272: proven
R273: proven
R274: proven
R275: proven
R276: proven
R277: proven
R278: proven
R279: proven
R280: proven
R281: proven
R282: proven
R283: proven
R284: proven
R285: proven
R286: proven
R287: proven
R288: proven
R289: proven
R290: proven
R291: proven
R292: proven
R293: proven
R294: proven
R295: proven
R296: proven
R297: proven
R298: proven
R299: proven
R300: proven
R301: proven
R302: proven
R303: proven
R304: proven
R305: proven
R306: proven
R307: proven
R308: proven
R309: proven
R310: proven
R311: proven
R312: proven
R313: proven
R314: proven
R315: proven
R316: proven
R317: proven
R318: proven
R319: proven
R320: proven
R321: proven
R322: proven
R323: proven
R324: proven
R325: proven
R326: proven
R327: proven
R328: proven
R329: proven
R330: proven
R331: proven
R332: proven
R333: proven
R334: proven
R335: proven
R336: proven
R337: proven
R338: proven
R339: proven
R340: proven
R341: proven
R342: proven
R343: proven
R344: proven
R345: proven
R346: proven
R347: proven
R348: proven
R349: proven
R350: proven
R351: proven
R352: proven
R353: proven
R354: proven
R355: proven
R356: proven
R357: proven
R358: proven
R359: proven
R360: proven
R361: proven
R362: proven
R363: proven
R364: proven
R365: proven
R366: proven
R367: proven
R368: proven
R369: proven
R370: proven
R371: proven
R372: proven
R373: proven
R374: proven
R375: proven
R376: proven
R377: proven
R378: proven
R379: proven
R380: proven
R381: proven
R382: proven
R383: proven
R384: proven
R385: proven
R386: proven
R387: proven
R388: proven
R389: proven
R390: proven
R391: proven
R392: proven
R393: proven
R394: proven
R395: proven
R396: proven
R397: proven
R398: proven
R399: proven
R400: proven
R401: proven
R402: proven
R403: proven
R404: proven
R405: proven
R406: proven
R407: proven
R408: proven
R409: proven
R410: proven
R411: proven
R412: proven
R413: proven
R414: proven
R415: proven
R416: proven
R417: proven
R418: proven
R419: proven
R420: proven
R421: proven
R422: proven
R423: proven
R424: proven
R425: proven
R426: proven
R427: proven
R428: proven
R429: proven
R430: proven
R431: proven
R432: proven
R433: proven
R434: proven
R435: proven
R436: proven
R437: proven
R438: proven
R439: proven
R440: proven
R441: proven
R442: proven
R443: proven
R444: proven
R445: proven
R446: proven
R447: proven
R448: proven
R449: proven
R450: proven
R451: proven
R452: proven
R453: proven
R454: proven
R455: proven
R456: proven
R457: proven
R458: proven
R459: proven
R460: proven
R461: proven
R462: proven
R463: proven
R464: proven
R465: proven
R466: proven
R467: proven
R468: proven
R469: proven
R470: proven
R471: proven
R472: proven
R473: proven
R474: proven
R475: proven
R476: proven
R477: proven
R478: proven
R479: proven
R480: proven
R481: proven
R482: proven
R483: proven
R484: proven
R485: proven
R486: proven
R487: proven
R488: proven
R489: proven
R490: proven
R491: proven
R492: proven
R493: proven
R542: proven
R494: proven
R495: proven
R496: proven
R497: proven
R498: proven
R499: proven
R500: proven
R501: proven
R502: proven
R503: proven
R504: proven
R505: proven
R506: proven
R507: proven
R508: proven
R509: proven
R510: proven
R511: proven
R512: proven
R513: proven
R514: proven
R515: proven
R516: proven
R517: proven
R518: proven
R519: proven
R520: proven
R521: proven
R522: proven
R523: proven
R524: proven
R525: proven
R526: proven
R527: proven
R528: proven
R529: proven
R530: proven
R531: proven
R532: proven
R533: proven
R534: proven
R535: proven
R536: proven
R537: proven
R538: proven
R539: proven
R540: proven
R541: proven
R543: proven
R544: proven
R545: proven
R546: proven
R547: proven
R548: proven
R549: proven
R550: proven
R551: proven
R552: proven
R553: proven
R554: proven
R555: proven
R556: proven
R557: proven
R558: proven
R559: proven
R560: proven
R561: proven
R562: proven
R563: proven
R564: proven
R565: proven
R566: proven
R567: proven
R568: proven
R569: proven
R570: proven
R571: proven
R572: proven
R573: proven
R574: proven
R575: proven
R576: proven
R70: proven
R87: proven
R94: proven
R35: proven
R48: proven
R11: proven
R2: proven
N1: not formalized
N2: not formalized
N4: not formalized -/
#guard_msgs in
#eval show CoreM Unit from do
  IO.println (← statusTable Canteen.Blueprints.SuperficialLoss.blueprint)

/-- info: L0: proven
L1: proven
L2: encoded
F1: fact
F2: fact
F3: fact
F4: fact
F5: fact
J-SIB: judgment call
J-LATE: judgment call
A1: proven
A2: proven
A3: proven
A4: proven
A5: proven
A6: proven
K: proven -/
#guard_msgs in
#eval show CoreM Unit from do
  IO.println (← statusTable Canteen.Blueprints.SiblingAndLateRepurchase.memo)

-- The sibling memo's conclusion rests on no judgment call.
#guard (Canteen.Blueprints.SiblingAndLateRepurchase.memo.restsOn "K").all
  fun id => !["J-SIB", "J-LATE"].contains id

-- The TFSA memo's conclusion rests on no judgment call, though a step along the way does.
#guard (Canteen.Blueprints.TfsaContribution.memo.restsOn "K").all (· != "J-AFF")
#guard (Canteen.Blueprints.TfsaContribution.memo.restsOn "A3").contains "J-AFF"

-- Every blueprint passes `check`: well formed, and nothing unproven.
#eval show CoreM Unit from do
  for (_, bp) in Canteen.Blueprints.all do check bp

end Canteen.Tests.Blueprint
