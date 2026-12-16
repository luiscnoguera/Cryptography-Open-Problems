import Std
import CryptoOpenProblems.SixUniformWitness

namespace EightBitExtension

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option warningAsError true

def table : List Nat :=
  [0, 38, 65, 219, 8, 238, 7, 86, 5, 173, 208, 198, 71, 39, 167, 114, 2, 50, 127, 252, 129, 117, 11, 64, 121, 199, 60, 63, 234, 151, 45, 229, 6, 248, 213, 158, 61, 9, 30, 153, 25, 111, 137, 74, 54, 132, 33, 47, 207, 37, 149, 206, 125, 93, 102, 241, 255, 150, 67, 144, 1, 175, 139, 145, 210, 80, 62, 190, 236, 92, 224, 108, 34, 20, 95, 195, 18, 176, 72, 101, 49, 46, 51, 36, 215, 29, 245, 128, 220, 56, 79, 230, 113, 142, 211, 212, 115, 233, 178, 194, 237, 57, 223, 196, 87, 188, 55, 200, 100, 221, 24, 136, 88, 73, 205, 84, 161, 99, 118, 165, 197, 247, 203, 42, 124, 225, 105, 3, 232, 242, 68, 96, 17, 162, 216, 138, 70, 130, 143, 109, 48, 148, 160, 28, 16, 157, 123, 4, 98, 183, 52, 104, 228, 76, 106, 243, 135, 26, 140, 13, 81, 184, 254, 192, 75, 171, 116, 246, 58, 250, 166, 141, 152, 89, 156, 90, 22, 112, 97, 186, 180, 244, 193, 168, 91, 154, 19, 40, 239, 251, 15, 134, 83, 122, 85, 31, 227, 169, 43, 147, 69, 103, 191, 10, 12, 253, 14, 185, 179, 214, 181, 146, 155, 164, 222, 231, 174, 159, 82, 119, 107, 94, 110, 226, 133, 201, 23, 163, 249, 187, 209, 182, 126, 66, 131, 218, 240, 77, 44, 21, 204, 177, 120, 35, 189, 27, 41, 235, 78, 170, 217, 53, 32, 172, 59, 202]

def value (x : Nat) : Nat := table.getD x 0

def pairValues (a : Nat) : List Nat :=
  ((List.range 256).filter (fun x => x < (x ^^^ a))).map (fun x => value x ^^^ value (x ^^^ a))

def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insert x ys

def checkRow (a : Nat) : Bool :=
  let sorted := (pairValues a).foldl (fun seen x => insert x seen) []
  (sorted.zip (sorted.drop 3)).all (fun (x,y) => x != y)

theorem permutation_table :
    table.length = 256 ∧ table.Nodup ∧ table.all (· < 256) = true := by decide

theorem prescribed_projection :
    (List.range 64).all (fun x => value x / 16 == CAR13619.value x) = true := by decide

theorem row_1 : checkRow 1 = true := by decide
theorem row_2 : checkRow 2 = true := by decide
theorem row_3 : checkRow 3 = true := by decide
theorem row_4 : checkRow 4 = true := by decide
theorem row_5 : checkRow 5 = true := by decide
theorem row_6 : checkRow 6 = true := by decide
theorem row_7 : checkRow 7 = true := by decide
theorem row_8 : checkRow 8 = true := by decide
theorem row_9 : checkRow 9 = true := by decide
theorem row_10 : checkRow 10 = true := by decide
theorem row_11 : checkRow 11 = true := by decide
theorem row_12 : checkRow 12 = true := by decide
theorem row_13 : checkRow 13 = true := by decide
theorem row_14 : checkRow 14 = true := by decide
theorem row_15 : checkRow 15 = true := by decide
theorem row_16 : checkRow 16 = true := by decide
theorem row_17 : checkRow 17 = true := by decide
theorem row_18 : checkRow 18 = true := by decide
theorem row_19 : checkRow 19 = true := by decide
theorem row_20 : checkRow 20 = true := by decide
theorem row_21 : checkRow 21 = true := by decide
theorem row_22 : checkRow 22 = true := by decide
theorem row_23 : checkRow 23 = true := by decide
theorem row_24 : checkRow 24 = true := by decide
theorem row_25 : checkRow 25 = true := by decide
theorem row_26 : checkRow 26 = true := by decide
theorem row_27 : checkRow 27 = true := by decide
theorem row_28 : checkRow 28 = true := by decide
theorem row_29 : checkRow 29 = true := by decide
theorem row_30 : checkRow 30 = true := by decide
theorem row_31 : checkRow 31 = true := by decide
theorem row_32 : checkRow 32 = true := by decide
theorem row_33 : checkRow 33 = true := by decide
theorem row_34 : checkRow 34 = true := by decide
theorem row_35 : checkRow 35 = true := by decide
theorem row_36 : checkRow 36 = true := by decide
theorem row_37 : checkRow 37 = true := by decide
theorem row_38 : checkRow 38 = true := by decide
theorem row_39 : checkRow 39 = true := by decide
theorem row_40 : checkRow 40 = true := by decide
theorem row_41 : checkRow 41 = true := by decide
theorem row_42 : checkRow 42 = true := by decide
theorem row_43 : checkRow 43 = true := by decide
theorem row_44 : checkRow 44 = true := by decide
theorem row_45 : checkRow 45 = true := by decide
theorem row_46 : checkRow 46 = true := by decide
theorem row_47 : checkRow 47 = true := by decide
theorem row_48 : checkRow 48 = true := by decide
theorem row_49 : checkRow 49 = true := by decide
theorem row_50 : checkRow 50 = true := by decide
theorem row_51 : checkRow 51 = true := by decide
theorem row_52 : checkRow 52 = true := by decide
theorem row_53 : checkRow 53 = true := by decide
theorem row_54 : checkRow 54 = true := by decide
theorem row_55 : checkRow 55 = true := by decide
theorem row_56 : checkRow 56 = true := by decide
theorem row_57 : checkRow 57 = true := by decide
theorem row_58 : checkRow 58 = true := by decide
theorem row_59 : checkRow 59 = true := by decide
theorem row_60 : checkRow 60 = true := by decide
theorem row_61 : checkRow 61 = true := by decide
theorem row_62 : checkRow 62 = true := by decide
theorem row_63 : checkRow 63 = true := by decide
theorem row_64 : checkRow 64 = true := by decide
theorem row_65 : checkRow 65 = true := by decide
theorem row_66 : checkRow 66 = true := by decide
theorem row_67 : checkRow 67 = true := by decide
theorem row_68 : checkRow 68 = true := by decide
theorem row_69 : checkRow 69 = true := by decide
theorem row_70 : checkRow 70 = true := by decide
theorem row_71 : checkRow 71 = true := by decide
theorem row_72 : checkRow 72 = true := by decide
theorem row_73 : checkRow 73 = true := by decide
theorem row_74 : checkRow 74 = true := by decide
theorem row_75 : checkRow 75 = true := by decide
theorem row_76 : checkRow 76 = true := by decide
theorem row_77 : checkRow 77 = true := by decide
theorem row_78 : checkRow 78 = true := by decide
theorem row_79 : checkRow 79 = true := by decide
theorem row_80 : checkRow 80 = true := by decide
theorem row_81 : checkRow 81 = true := by decide
theorem row_82 : checkRow 82 = true := by decide
theorem row_83 : checkRow 83 = true := by decide
theorem row_84 : checkRow 84 = true := by decide
theorem row_85 : checkRow 85 = true := by decide
theorem row_86 : checkRow 86 = true := by decide
theorem row_87 : checkRow 87 = true := by decide
theorem row_88 : checkRow 88 = true := by decide
theorem row_89 : checkRow 89 = true := by decide
theorem row_90 : checkRow 90 = true := by decide
theorem row_91 : checkRow 91 = true := by decide
theorem row_92 : checkRow 92 = true := by decide
theorem row_93 : checkRow 93 = true := by decide
theorem row_94 : checkRow 94 = true := by decide
theorem row_95 : checkRow 95 = true := by decide
theorem row_96 : checkRow 96 = true := by decide
theorem row_97 : checkRow 97 = true := by decide
theorem row_98 : checkRow 98 = true := by decide
theorem row_99 : checkRow 99 = true := by decide
theorem row_100 : checkRow 100 = true := by decide
theorem row_101 : checkRow 101 = true := by decide
theorem row_102 : checkRow 102 = true := by decide
theorem row_103 : checkRow 103 = true := by decide
theorem row_104 : checkRow 104 = true := by decide
theorem row_105 : checkRow 105 = true := by decide
theorem row_106 : checkRow 106 = true := by decide
theorem row_107 : checkRow 107 = true := by decide
theorem row_108 : checkRow 108 = true := by decide
theorem row_109 : checkRow 109 = true := by decide
theorem row_110 : checkRow 110 = true := by decide
theorem row_111 : checkRow 111 = true := by decide
theorem row_112 : checkRow 112 = true := by decide
theorem row_113 : checkRow 113 = true := by decide
theorem row_114 : checkRow 114 = true := by decide
theorem row_115 : checkRow 115 = true := by decide
theorem row_116 : checkRow 116 = true := by decide
theorem row_117 : checkRow 117 = true := by decide
theorem row_118 : checkRow 118 = true := by decide
theorem row_119 : checkRow 119 = true := by decide
theorem row_120 : checkRow 120 = true := by decide
theorem row_121 : checkRow 121 = true := by decide
theorem row_122 : checkRow 122 = true := by decide
theorem row_123 : checkRow 123 = true := by decide
theorem row_124 : checkRow 124 = true := by decide
theorem row_125 : checkRow 125 = true := by decide
theorem row_126 : checkRow 126 = true := by decide
theorem row_127 : checkRow 127 = true := by decide
theorem row_128 : checkRow 128 = true := by decide
theorem row_129 : checkRow 129 = true := by decide
theorem row_130 : checkRow 130 = true := by decide
theorem row_131 : checkRow 131 = true := by decide
theorem row_132 : checkRow 132 = true := by decide
theorem row_133 : checkRow 133 = true := by decide
theorem row_134 : checkRow 134 = true := by decide
theorem row_135 : checkRow 135 = true := by decide
theorem row_136 : checkRow 136 = true := by decide
theorem row_137 : checkRow 137 = true := by decide
theorem row_138 : checkRow 138 = true := by decide
theorem row_139 : checkRow 139 = true := by decide
theorem row_140 : checkRow 140 = true := by decide
theorem row_141 : checkRow 141 = true := by decide
theorem row_142 : checkRow 142 = true := by decide
theorem row_143 : checkRow 143 = true := by decide
theorem row_144 : checkRow 144 = true := by decide
theorem row_145 : checkRow 145 = true := by decide
theorem row_146 : checkRow 146 = true := by decide
theorem row_147 : checkRow 147 = true := by decide
theorem row_148 : checkRow 148 = true := by decide
theorem row_149 : checkRow 149 = true := by decide
theorem row_150 : checkRow 150 = true := by decide
theorem row_151 : checkRow 151 = true := by decide
theorem row_152 : checkRow 152 = true := by decide
theorem row_153 : checkRow 153 = true := by decide
theorem row_154 : checkRow 154 = true := by decide
theorem row_155 : checkRow 155 = true := by decide
theorem row_156 : checkRow 156 = true := by decide
theorem row_157 : checkRow 157 = true := by decide
theorem row_158 : checkRow 158 = true := by decide
theorem row_159 : checkRow 159 = true := by decide
theorem row_160 : checkRow 160 = true := by decide
theorem row_161 : checkRow 161 = true := by decide
theorem row_162 : checkRow 162 = true := by decide
theorem row_163 : checkRow 163 = true := by decide
theorem row_164 : checkRow 164 = true := by decide
theorem row_165 : checkRow 165 = true := by decide
theorem row_166 : checkRow 166 = true := by decide
theorem row_167 : checkRow 167 = true := by decide
theorem row_168 : checkRow 168 = true := by decide
theorem row_169 : checkRow 169 = true := by decide
theorem row_170 : checkRow 170 = true := by decide
theorem row_171 : checkRow 171 = true := by decide
theorem row_172 : checkRow 172 = true := by decide
theorem row_173 : checkRow 173 = true := by decide
theorem row_174 : checkRow 174 = true := by decide
theorem row_175 : checkRow 175 = true := by decide
theorem row_176 : checkRow 176 = true := by decide
theorem row_177 : checkRow 177 = true := by decide
theorem row_178 : checkRow 178 = true := by decide
theorem row_179 : checkRow 179 = true := by decide
theorem row_180 : checkRow 180 = true := by decide
theorem row_181 : checkRow 181 = true := by decide
theorem row_182 : checkRow 182 = true := by decide
theorem row_183 : checkRow 183 = true := by decide
theorem row_184 : checkRow 184 = true := by decide
theorem row_185 : checkRow 185 = true := by decide
theorem row_186 : checkRow 186 = true := by decide
theorem row_187 : checkRow 187 = true := by decide
theorem row_188 : checkRow 188 = true := by decide
theorem row_189 : checkRow 189 = true := by decide
theorem row_190 : checkRow 190 = true := by decide
theorem row_191 : checkRow 191 = true := by decide
theorem row_192 : checkRow 192 = true := by decide
theorem row_193 : checkRow 193 = true := by decide
theorem row_194 : checkRow 194 = true := by decide
theorem row_195 : checkRow 195 = true := by decide
theorem row_196 : checkRow 196 = true := by decide
theorem row_197 : checkRow 197 = true := by decide
theorem row_198 : checkRow 198 = true := by decide
theorem row_199 : checkRow 199 = true := by decide
theorem row_200 : checkRow 200 = true := by decide
theorem row_201 : checkRow 201 = true := by decide
theorem row_202 : checkRow 202 = true := by decide
theorem row_203 : checkRow 203 = true := by decide
theorem row_204 : checkRow 204 = true := by decide
theorem row_205 : checkRow 205 = true := by decide
theorem row_206 : checkRow 206 = true := by decide
theorem row_207 : checkRow 207 = true := by decide
theorem row_208 : checkRow 208 = true := by decide
theorem row_209 : checkRow 209 = true := by decide
theorem row_210 : checkRow 210 = true := by decide
theorem row_211 : checkRow 211 = true := by decide
theorem row_212 : checkRow 212 = true := by decide
theorem row_213 : checkRow 213 = true := by decide
theorem row_214 : checkRow 214 = true := by decide
theorem row_215 : checkRow 215 = true := by decide
theorem row_216 : checkRow 216 = true := by decide
theorem row_217 : checkRow 217 = true := by decide
theorem row_218 : checkRow 218 = true := by decide
theorem row_219 : checkRow 219 = true := by decide
theorem row_220 : checkRow 220 = true := by decide
theorem row_221 : checkRow 221 = true := by decide
theorem row_222 : checkRow 222 = true := by decide
theorem row_223 : checkRow 223 = true := by decide
theorem row_224 : checkRow 224 = true := by decide
theorem row_225 : checkRow 225 = true := by decide
theorem row_226 : checkRow 226 = true := by decide
theorem row_227 : checkRow 227 = true := by decide
theorem row_228 : checkRow 228 = true := by decide
theorem row_229 : checkRow 229 = true := by decide
theorem row_230 : checkRow 230 = true := by decide
theorem row_231 : checkRow 231 = true := by decide
theorem row_232 : checkRow 232 = true := by decide
theorem row_233 : checkRow 233 = true := by decide
theorem row_234 : checkRow 234 = true := by decide
theorem row_235 : checkRow 235 = true := by decide
theorem row_236 : checkRow 236 = true := by decide
theorem row_237 : checkRow 237 = true := by decide
theorem row_238 : checkRow 238 = true := by decide
theorem row_239 : checkRow 239 = true := by decide
theorem row_240 : checkRow 240 = true := by decide
theorem row_241 : checkRow 241 = true := by decide
theorem row_242 : checkRow 242 = true := by decide
theorem row_243 : checkRow 243 = true := by decide
theorem row_244 : checkRow 244 = true := by decide
theorem row_245 : checkRow 245 = true := by decide
theorem row_246 : checkRow 246 = true := by decide
theorem row_247 : checkRow 247 = true := by decide
theorem row_248 : checkRow 248 = true := by decide
theorem row_249 : checkRow 249 = true := by decide
theorem row_250 : checkRow 250 = true := by decide
theorem row_251 : checkRow 251 = true := by decide
theorem row_252 : checkRow 252 = true := by decide
theorem row_253 : checkRow 253 = true := by decide
theorem row_254 : checkRow 254 = true := by decide
theorem row_255 : checkRow 255 = true := by decide

theorem attained :
    ((List.range 256).filter (fun x => (value x ^^^ value (x ^^^ 1)) == 140)).length = 6 := by decide

#print axioms permutation_table
#print axioms prescribed_projection
#print axioms row_1
#print axioms row_255
#print axioms attained

end EightBitExtension
