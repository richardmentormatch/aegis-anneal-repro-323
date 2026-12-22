-- Copyright 2026 The Fuchsia Authors
--
-- Licensed under a BSD-style license <LICENSE-BSD>, Apache License, Version 2.0
-- <LICENSE-APACHE or https://www.apache.org/licenses/LICENSE-2.0>, or the MIT
-- license <LICENSE-MIT or https://opensource.org/licenses/MIT>, at your option.
-- This file may not be copied, modified, or distributed except according to
-- those terms.

module
prelude
public import Trusted.MirAst

@[expose] public section

namespace Captured

abbrev ty_0 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.enum {
    id := 550749675,
    discrWidth := Trusted.MirAst.IntWidth.isize,
    discrSigned := true,
    tagRepr := (Trusted.MirAst.EnumTagRepr.scalar Trusted.MirAst.IntWidth.i8 false),
    discriminants := [0, 1, 2, 3]
  })

abbrev ty_1 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 2271991 1 0 []) [])

abbrev ty_2 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 4193676073 1 0 [0]) [
    ty_0
  ])

abbrev ty_3 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.adtEnum {
    id := 3937985808,
    size := 1,
    alignLog2 := 0,
    discrWidth := Trusted.MirAst.IntWidth.isize,
    discrSigned := true,
    discriminants := [0, 1],
    tagOffset := 0,
    tagWidth := Trusted.MirAst.IntWidth.i8,
    tagSigned := false,
    tagValidStart := 255,
    tagValidEnd := 3,
    encoding := (Trusted.MirAst.AdtTagEncoding.niche 1 0 0 255)
  } [
    ty_1,
    ty_2
  ])

abbrev ty_4 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.enum {
    id := 3101498244,
    discrWidth := Trusted.MirAst.IntWidth.isize,
    discrSigned := true,
    tagRepr := (Trusted.MirAst.EnumTagRepr.scalar Trusted.MirAst.IntWidth.i8 false),
    discriminants := [0, 1, 2, 3]
  })

abbrev ty_5 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.enum {
    id := 4015392217,
    discrWidth := Trusted.MirAst.IntWidth.isize,
    discrSigned := true,
    tagRepr := (Trusted.MirAst.EnumTagRepr.scalar Trusted.MirAst.IntWidth.i8 false),
    discriminants := [0, 1, 2, 3, 4]
  })

abbrev ty_6 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 484250670 2 0 [0, 1]) [
    ty_0,
    ty_5
  ])

abbrev ty_7 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 1138288488 1 0 []) [])

abbrev ty_8 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 2478892080 1 0 [0]) [
    ty_0
  ])

abbrev ty_9 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 1501781927 1 0 []) [])

abbrev ty_10 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 801706635 1 0 []) [])

abbrev ty_11 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.adtEnum {
    id := 3626152604,
    size := 1,
    alignLog2 := 0,
    discrWidth := Trusted.MirAst.IntWidth.isize,
    discrSigned := true,
    discriminants := [0, 1, 2],
    tagOffset := 0,
    tagWidth := Trusted.MirAst.IntWidth.i8,
    tagSigned := false,
    tagValidStart := 0,
    tagValidEnd := 5,
    encoding := (Trusted.MirAst.AdtTagEncoding.niche 0 1 2 4)
  } [
    ty_8,
    ty_9,
    ty_10
  ])

abbrev ty_12 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.struct_ (Trusted.MirAst.StructLayout.mk 1451696326 1 0 [0]) [
    ty_11
  ])

abbrev ty_13 : Trusted.MirAst.MirTy :=
  (Trusted.MirAst.MirTy.adtEnum {
    id := 3590143271,
    size := 1,
    alignLog2 := 0,
    discrWidth := Trusted.MirAst.IntWidth.isize,
    discrSigned := true,
    discriminants := [0, 1],
    tagOffset := 0,
    tagWidth := Trusted.MirAst.IntWidth.i8,
    tagSigned := false,
    tagValidStart := 255,
    tagValidEnd := 5,
    encoding := (Trusted.MirAst.AdtTagEncoding.niche 1 0 0 255)
  } [
    ty_7,
    ty_12
  ])

def body_0 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.bool,
      ty_0,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0),
      ty_0,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageLive 2),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 2 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 1 []))),
          (Trusted.MirAst.StatementKind.storageLive 3),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 5 []) (Trusted.MirAst.Rvalue.useRetag (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0) (Trusted.MirAst.ConstLit.rodataRef [(Trusted.MirAst.RodataByte.init 2)] 0 0 none))))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 5 [Trusted.MirAst.ProjectionElem.deref])))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.callNe
          8
          [
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 2 [])),
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 3 []))
          ]
          (Trusted.MirAst.Place.mk 0 [])
          (some 1)
          Trusted.MirAst.UnwindAction.continue_),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageDead 3),
          (Trusted.MirAst.StatementKind.storageDead 2)
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 83), (_root_.Char.ofNat 116)])
      (_root_.String.ofList [(_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 117), (_root_.Char.ofNat 110), (_root_.Char.ofNat 116), (_root_.Char.ofNat 101), (_root_.Char.ofNat 100)])),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_1 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.bool,
      ty_0,
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true)
    ],
    basicBlocks := [
      ({
        statements := [
          Trusted.MirAst.StatementKind.nop,
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 2 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 1 [])))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.switchInt
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 2 []))
          (Trusted.MirAst.SwitchTargets.mk
            [
              ((BitVec.ofNat 128 2), 2),
              ((BitVec.ofNat 128 3), 2)
            ]
            1)),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.bool (Trusted.MirAst.ConstLit.scalar (BitVec.ofNat 128 0))))))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 3),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.bool (Trusted.MirAst.ConstLit.scalar (BitVec.ofNat 128 1))))))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 3),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 83), (_root_.Char.ofNat 116)])
      (_root_.String.ofList [(_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 115), (_root_.Char.ofNat 101), (_root_.Char.ofNat 116), (_root_.Char.ofNat 116), (_root_.Char.ofNat 108), (_root_.Char.ofNat 101), (_root_.Char.ofNat 100)])),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_2 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      ty_3,
      ty_4,
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      ty_0,
      ty_0
    ],
    basicBlocks := [
      ({
        statements := [
          Trusted.MirAst.StatementKind.nop,
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 2 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 1 [])))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.switchInt
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 2 []))
          (Trusted.MirAst.SwitchTargets.mk
            [
              ((BitVec.ofNat 128 0), 4),
              ((BitVec.ofNat 128 1), 3),
              ((BitVec.ofNat 128 2), 2),
              ((BitVec.ofNat 128 3), 2)
            ]
            1)),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [],
        terminator := Trusted.MirAst.TerminatorKind.unreachable,
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_3 0 []))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 5),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageLive 4),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 4 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_0 0 [])),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_3 1 [
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 4 []))
          ])),
          (Trusted.MirAst.StatementKind.storageDead 4)
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 5),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageLive 3),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_0 1 [])),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_3 1 [
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 3 []))
          ])),
          (Trusted.MirAst.StatementKind.storageDead 3)
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 5),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 105), (_root_.Char.ofNat 110)])
      (_root_.String.ofList [(_root_.Char.ofNat 105), (_root_.Char.ofNat 116), (_root_.Char.ofNat 105), (_root_.Char.ofNat 97), (_root_.Char.ofNat 108)])),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_3_blocks_c0 : _root_.List Trusted.MirAst.BasicBlock :=
  [
    ({
      statements := [
        (Trusted.MirAst.StatementKind.storageLive 3),
        (Trusted.MirAst.StatementKind.storageLive 4),
        (Trusted.MirAst.StatementKind.storageLive 5),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 5 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 1 [])))),
        (Trusted.MirAst.StatementKind.storageLive 6),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 6 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 2 [])))),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 4 []) (Trusted.MirAst.Rvalue.aggregateStruct ty_6 [
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 5 [])),
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 6 []))
        ])),
        (Trusted.MirAst.StatementKind.storageDead 6),
        (Trusted.MirAst.StatementKind.storageDead 5),
        Trusted.MirAst.StatementKind.nop,
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 8 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [(Trusted.MirAst.ProjectionElem.field 0 ty_0)])))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.switchInt
        (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 8 []))
        (Trusted.MirAst.SwitchTargets.mk
          [
            ((BitVec.ofNat 128 0), 2)
          ]
          1)),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 11 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [(Trusted.MirAst.ProjectionElem.field 1 ty_5)])))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.switchInt
        (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 11 []))
        (Trusted.MirAst.SwitchTargets.mk
          [
            ((BitVec.ofNat 128 2), 4),
            ((BitVec.ofNat 128 3), 14),
            ((BitVec.ofNat 128 4), 5)
          ]
          3)),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 7 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [(Trusted.MirAst.ProjectionElem.field 1 ty_5)])))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.switchInt
        (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 7 []))
        (Trusted.MirAst.SwitchTargets.mk
          [
            ((BitVec.ofNat 128 0), 16),
            ((BitVec.ofNat 128 1), 15)
          ]
          1)),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 12 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [(Trusted.MirAst.ProjectionElem.field 0 ty_0)])))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.switchInt
        (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 12 []))
        (Trusted.MirAst.SwitchTargets.mk
          [
            ((BitVec.ofNat 128 1), 7),
            ((BitVec.ofNat 128 2), 7),
            ((BitVec.ofNat 128 3), 7)
          ]
          6)),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 9 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [(Trusted.MirAst.ProjectionElem.field 0 ty_0)])))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.switchInt
        (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 9 []))
        (Trusted.MirAst.SwitchTargets.mk
          [
            ((BitVec.ofNat 128 0), 13),
            ((BitVec.ofNat 128 1), 12),
            ((BitVec.ofNat 128 2), 12),
            ((BitVec.ofNat 128 3), 11)
          ]
          3)),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 10 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [(Trusted.MirAst.ProjectionElem.field 0 ty_0)])))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.switchInt
        (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 10 []))
        (Trusted.MirAst.SwitchTargets.mk
          [
            ((BitVec.ofNat 128 0), 9),
            ((BitVec.ofNat 128 1), 9),
            ((BitVec.ofNat 128 2), 10),
            ((BitVec.ofNat 128 3), 10)
          ]
          3)),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [],
      terminator := Trusted.MirAst.TerminatorKind.unreachable,
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 13 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [(Trusted.MirAst.ProjectionElem.field 1 ty_5)])))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.switchInt
        (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 13 []))
        (Trusted.MirAst.SwitchTargets.mk
          [
            ((BitVec.ofNat 128 0), 8),
            ((BitVec.ofNat 128 1), 8)
          ]
          6)),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_13 0 [])),
        (Trusted.MirAst.StatementKind.storageDead 4),
        (Trusted.MirAst.StatementKind.storageDead 3)
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 18),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.storageLive 18),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 18 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 1 [])))),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 0 [
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 18 []))
        ])),
        (Trusted.MirAst.StatementKind.storageDead 18)
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 2 []))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.storageLive 17),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 17 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_0 3 [])),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 0 [
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 17 []))
        ])),
        (Trusted.MirAst.StatementKind.storageDead 17)
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.storageLive 16),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 16 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_0 2 [])),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 0 [
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 16 []))
        ])),
        (Trusted.MirAst.StatementKind.storageDead 16)
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 2 []))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.storageLive 15),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 15 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_0 3 [])),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 0 [
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 15 []))
        ])),
        (Trusted.MirAst.StatementKind.storageDead 15)
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 1 []))
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock)
  ]

def body_3_blocks_c1 : _root_.List Trusted.MirAst.BasicBlock :=
  [
    ({
      statements := [
        (Trusted.MirAst.StatementKind.storageLive 14),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 14 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_0 1 [])),
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_11 0 [
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 14 []))
        ])),
        (Trusted.MirAst.StatementKind.storageDead 14)
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 17),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [
        (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.aggregateAdtEnum ty_13 1 [
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 3 []))
        ])),
        (Trusted.MirAst.StatementKind.storageDead 4),
        (Trusted.MirAst.StatementKind.storageDead 3)
      ],
      terminator := (Trusted.MirAst.TerminatorKind.goto 18),
      cleanup := false
    } : Trusted.MirAst.BasicBlock),
    ({
      statements := [],
      terminator := Trusted.MirAst.TerminatorKind.return_,
      cleanup := false
    } : Trusted.MirAst.BasicBlock)
  ]

def body_3 : Trusted.MirAst.Body :=
  {
    argumentCount := 2,
    isUnsafe := false,
    locals := (_root_.List.append [
        ty_13,
        ty_0,
        ty_5,
        ty_11,
        ty_6,
        ty_0,
        ty_5,
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        ty_0,
        ty_0
      ]
      [
        ty_0,
        ty_0,
        ty_0,
        Trusted.MirAst.MirTy.never
      ]),
    basicBlocks := (_root_.List.append body_3_blocks_c0
      body_3_blocks_c1),
    identity := (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116)])
      (_root_.String.ofList [(_root_.Char.ofNat 101), (_root_.Char.ofNat 112)])),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_4 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      ty_4,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_4)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 68)])
        (_root_.String.ofList [(_root_.Char.ofNat 101), (_root_.Char.ofNat 99), (_root_.Char.ofNat 105), (_root_.Char.ofNat 115), (_root_.Char.ofNat 105), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 67), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58)])
        (_root_.String.ofList [(_root_.Char.ofNat 99), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_5 : Trusted.MirAst.Body :=
  {
    argumentCount := 2,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.bool,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_4),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_4),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_4),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_4),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true)
    ],
    basicBlocks := [
      ({
        statements := (_root_.List.append [
            (Trusted.MirAst.StatementKind.storageLive 3),
            (Trusted.MirAst.StatementKind.storageLive 4),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 4 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.storageDead 4),
            (Trusted.MirAst.StatementKind.storageLive 5),
            (Trusted.MirAst.StatementKind.storageLive 6),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 6 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 2 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 5 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 6 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.storageDead 6),
            (Trusted.MirAst.StatementKind.storageLive 7),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 7 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 3 [])))),
            (Trusted.MirAst.StatementKind.storageLive 8),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 8 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 5 [])))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.binaryOp Trusted.MirAst.BinOp.eq (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 7 [])) (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 8 [])))),
            (Trusted.MirAst.StatementKind.storageDead 8)
          ]
          [
            (Trusted.MirAst.StatementKind.storageDead 7),
            (Trusted.MirAst.StatementKind.storageDead 5),
            (Trusted.MirAst.StatementKind.storageDead 3)
          ]),
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 68)])
        (_root_.String.ofList [(_root_.Char.ofNat 101), (_root_.Char.ofNat 99), (_root_.Char.ofNat 105), (_root_.Char.ofNat 115), (_root_.Char.ofNat 105), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 109), (_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 80), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 116), (_root_.Char.ofNat 105), (_root_.Char.ofNat 97), (_root_.Char.ofNat 108), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62)])
        (_root_.String.ofList [(_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 101), (_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_6 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.unit,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_4)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.unit Trusted.MirAst.ConstLit.zeroSized))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 68)])
        (_root_.String.ofList [(_root_.Char.ofNat 101), (_root_.Char.ofNat 99), (_root_.Char.ofNat 105), (_root_.Char.ofNat 115), (_root_.Char.ofNat 105), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 109), (_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 115), (_root_.Char.ofNat 101), (_root_.Char.ofNat 114)])
        (_root_.String.ofList [(_root_.Char.ofNat 116), (_root_.Char.ofNat 95), (_root_.Char.ofNat 102), (_root_.Char.ofNat 105), (_root_.Char.ofNat 101), (_root_.Char.ofNat 108), (_root_.Char.ofNat 100), (_root_.Char.ofNat 115), (_root_.Char.ofNat 95), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 95), (_root_.Char.ofNat 101), (_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_7 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      ty_0,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 83)])
        (_root_.String.ofList [(_root_.Char.ofNat 116), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 108), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 67), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 108)])
        (_root_.String.ofList [(_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_8 : Trusted.MirAst.Body :=
  {
    argumentCount := 2,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.bool,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true)
    ],
    basicBlocks := [
      ({
        statements := (_root_.List.append [
            (Trusted.MirAst.StatementKind.storageLive 3),
            (Trusted.MirAst.StatementKind.storageLive 4),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 4 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.storageDead 4),
            (Trusted.MirAst.StatementKind.storageLive 5),
            (Trusted.MirAst.StatementKind.storageLive 6),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 6 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 2 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 5 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 6 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.storageDead 6),
            (Trusted.MirAst.StatementKind.storageLive 7),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 7 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 3 [])))),
            (Trusted.MirAst.StatementKind.storageLive 8),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 8 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 5 [])))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.binaryOp Trusted.MirAst.BinOp.eq (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 7 [])) (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 8 [])))),
            (Trusted.MirAst.StatementKind.storageDead 8)
          ]
          [
            (Trusted.MirAst.StatementKind.storageDead 7),
            (Trusted.MirAst.StatementKind.storageDead 5),
            (Trusted.MirAst.StatementKind.storageDead 3)
          ]),
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 83)])
        (_root_.String.ofList [(_root_.Char.ofNat 116), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 109), (_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 80), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 116), (_root_.Char.ofNat 105), (_root_.Char.ofNat 97), (_root_.Char.ofNat 108), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58)])
        (_root_.String.ofList [(_root_.Char.ofNat 101), (_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_9 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.unit,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.unit Trusted.MirAst.ConstLit.zeroSized))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 83)])
        (_root_.String.ofList [(_root_.Char.ofNat 116), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 109), (_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 115), (_root_.Char.ofNat 101), (_root_.Char.ofNat 114), (_root_.Char.ofNat 116), (_root_.Char.ofNat 95)])
        (_root_.String.ofList [(_root_.Char.ofNat 102), (_root_.Char.ofNat 105), (_root_.Char.ofNat 101), (_root_.Char.ofNat 108), (_root_.Char.ofNat 100), (_root_.Char.ofNat 115), (_root_.Char.ofNat 95), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 95), (_root_.Char.ofNat 101), (_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_10 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      ty_5,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_5)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 69)])
        (_root_.String.ofList [(_root_.Char.ofNat 118), (_root_.Char.ofNat 101), (_root_.Char.ofNat 110), (_root_.Char.ofNat 116), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 108)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 67), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111)])
        (_root_.String.ofList [(_root_.Char.ofNat 110), (_root_.Char.ofNat 101)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_11 : Trusted.MirAst.Body :=
  {
    argumentCount := 2,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.bool,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_5),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_5),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_5),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_5),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
      (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true)
    ],
    basicBlocks := [
      ({
        statements := (_root_.List.append [
            (Trusted.MirAst.StatementKind.storageLive 3),
            (Trusted.MirAst.StatementKind.storageLive 4),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 4 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.storageDead 4),
            (Trusted.MirAst.StatementKind.storageLive 5),
            (Trusted.MirAst.StatementKind.storageLive 6),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 6 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 2 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 5 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 6 [Trusted.MirAst.ProjectionElem.deref]))),
            (Trusted.MirAst.StatementKind.storageDead 6),
            (Trusted.MirAst.StatementKind.storageLive 7),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 7 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 3 [])))),
            (Trusted.MirAst.StatementKind.storageLive 8),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 8 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 5 [])))),
            (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.binaryOp Trusted.MirAst.BinOp.eq (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 7 [])) (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 8 [])))),
            (Trusted.MirAst.StatementKind.storageDead 8)
          ]
          [
            (Trusted.MirAst.StatementKind.storageDead 7),
            (Trusted.MirAst.StatementKind.storageDead 5),
            (Trusted.MirAst.StatementKind.storageDead 3)
          ]),
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 69)])
        (_root_.String.ofList [(_root_.Char.ofNat 118), (_root_.Char.ofNat 101), (_root_.Char.ofNat 110), (_root_.Char.ofNat 116), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 109)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 80), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 116), (_root_.Char.ofNat 105), (_root_.Char.ofNat 97), (_root_.Char.ofNat 108), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 101)])
        (_root_.String.ofList [(_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_12 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.unit,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_5)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.unit Trusted.MirAst.ConstLit.zeroSized))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 69)])
        (_root_.String.ofList [(_root_.Char.ofNat 118), (_root_.Char.ofNat 101), (_root_.Char.ofNat 110), (_root_.Char.ofNat 116), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 109)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 115), (_root_.Char.ofNat 101), (_root_.Char.ofNat 114), (_root_.Char.ofNat 116), (_root_.Char.ofNat 95), (_root_.Char.ofNat 102)])
        (_root_.String.ofList [(_root_.Char.ofNat 105), (_root_.Char.ofNat 101), (_root_.Char.ofNat 108), (_root_.Char.ofNat 100), (_root_.Char.ofNat 115), (_root_.Char.ofNat 95), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 95), (_root_.Char.ofNat 101), (_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_13 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      ty_11,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 65)])
        (_root_.String.ofList [(_root_.Char.ofNat 102), (_root_.Char.ofNat 116), (_root_.Char.ofNat 101), (_root_.Char.ofNat 114), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 108)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 67), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111), (_root_.Char.ofNat 110), (_root_.Char.ofNat 101), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 108), (_root_.Char.ofNat 111)])
        (_root_.String.ofList [(_root_.Char.ofNat 110), (_root_.Char.ofNat 101)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_14 : Trusted.MirAst.Body :=
  {
    argumentCount := 2,
    isUnsafe := false,
    locals := (_root_.List.append [
        Trusted.MirAst.MirTy.bool,
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        Trusted.MirAst.MirTy.bool,
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.tuple [
          (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
          (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11)
        ]),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.int Trusted.MirAst.IntWidth.isize true),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0)
      ]
      [
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0)),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_0)),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11),
        (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11)
      ]),
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageLive 3),
          (Trusted.MirAst.StatementKind.storageLive 4),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 4 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 1 [Trusted.MirAst.ProjectionElem.deref]))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 3 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 4 [Trusted.MirAst.ProjectionElem.deref]))),
          (Trusted.MirAst.StatementKind.storageDead 4),
          (Trusted.MirAst.StatementKind.storageLive 5),
          (Trusted.MirAst.StatementKind.storageLive 6),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 6 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 2 [Trusted.MirAst.ProjectionElem.deref]))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 5 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 6 [Trusted.MirAst.ProjectionElem.deref]))),
          (Trusted.MirAst.StatementKind.storageDead 6),
          (Trusted.MirAst.StatementKind.storageLive 7),
          (Trusted.MirAst.StatementKind.storageLive 8),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 8 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 3 [])))),
          (Trusted.MirAst.StatementKind.storageLive 9),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 9 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 5 [])))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 7 []) (Trusted.MirAst.Rvalue.binaryOp Trusted.MirAst.BinOp.eq (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 8 [])) (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 9 []))))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.switchInt
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 7 []))
          (Trusted.MirAst.SwitchTargets.mk
            [
              ((BitVec.ofNat 128 0), 2)
            ]
            1)),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageDead 9),
          (Trusted.MirAst.StatementKind.storageDead 8),
          (Trusted.MirAst.StatementKind.storageLive 10),
          (Trusted.MirAst.StatementKind.storageLive 11),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 11 []) (Trusted.MirAst.Rvalue.useRetag (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 1 [])))),
          (Trusted.MirAst.StatementKind.storageLive 12),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 12 []) (Trusted.MirAst.Rvalue.useRetag (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 2 [])))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 10 []) (Trusted.MirAst.Rvalue.aggregateTuple [
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 11 [])),
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 12 []))
          ])),
          (Trusted.MirAst.StatementKind.storageDead 12),
          (Trusted.MirAst.StatementKind.storageDead 11),
          Trusted.MirAst.StatementKind.nop,
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 19 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 10 [(Trusted.MirAst.ProjectionElem.field 0 (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11))])))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 14 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 19 [Trusted.MirAst.ProjectionElem.deref])))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.switchInt
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 14 []))
          (Trusted.MirAst.SwitchTargets.mk
            [
              ((BitVec.ofNat 128 0), 4)
            ]
            3)),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageDead 9),
          (Trusted.MirAst.StatementKind.storageDead 8),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.bool (Trusted.MirAst.ConstLit.scalar (BitVec.ofNat 128 0))))))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 8),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.bool (Trusted.MirAst.ConstLit.scalar (BitVec.ofNat 128 1))))))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 7),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 20 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 10 [(Trusted.MirAst.ProjectionElem.field 1 (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11))])))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 13 []) (Trusted.MirAst.Rvalue.discriminant (Trusted.MirAst.Place.mk 20 [Trusted.MirAst.ProjectionElem.deref])))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.switchInt
          (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 13 []))
          (Trusted.MirAst.SwitchTargets.mk
            [
              ((BitVec.ofNat 128 0), 5)
            ]
            3)),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageLive 15),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 21 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 10 [(Trusted.MirAst.ProjectionElem.field 0 (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11))])))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 15 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 21 [Trusted.MirAst.ProjectionElem.deref, (Trusted.MirAst.ProjectionElem.downcast 0), (Trusted.MirAst.ProjectionElem.field 0 ty_0)]))),
          (Trusted.MirAst.StatementKind.storageLive 16),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 22 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.copy (Trusted.MirAst.Place.mk 10 [(Trusted.MirAst.ProjectionElem.field 1 (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11))])))),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 16 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 22 [Trusted.MirAst.ProjectionElem.deref, (Trusted.MirAst.ProjectionElem.downcast 0), (Trusted.MirAst.ProjectionElem.field 0 ty_0)]))),
          (Trusted.MirAst.StatementKind.storageLive 17),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 17 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 15 []))),
          (Trusted.MirAst.StatementKind.storageLive 18),
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 18 []) (Trusted.MirAst.Rvalue.ref Trusted.MirAst.Mutability.shared (Trusted.MirAst.Place.mk 16 [])))
        ],
        terminator := (Trusted.MirAst.TerminatorKind.callVia
          (Trusted.MirAst.CallVia.refPartialEq false)
          8
          [
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 17 [])),
            (Trusted.MirAst.Operand.move (Trusted.MirAst.Place.mk 18 []))
          ]
          (Trusted.MirAst.Place.mk 0 [])
          (some 6)
          Trusted.MirAst.UnwindAction.continue_),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageDead 18),
          (Trusted.MirAst.StatementKind.storageDead 17),
          (Trusted.MirAst.StatementKind.storageDead 16),
          (Trusted.MirAst.StatementKind.storageDead 15)
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 7),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageDead 10)
        ],
        terminator := (Trusted.MirAst.TerminatorKind.goto 8),
        cleanup := false
      } : Trusted.MirAst.BasicBlock),
      ({
        statements := [
          (Trusted.MirAst.StatementKind.storageDead 7),
          (Trusted.MirAst.StatementKind.storageDead 5),
          (Trusted.MirAst.StatementKind.storageDead 3)
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 65)])
        (_root_.String.ofList [(_root_.Char.ofNat 102), (_root_.Char.ofNat 116), (_root_.Char.ofNat 101), (_root_.Char.ofNat 114), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 109)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 80), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 116), (_root_.Char.ofNat 105), (_root_.Char.ofNat 97), (_root_.Char.ofNat 108), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 101)])
        (_root_.String.ofList [(_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def body_15 : Trusted.MirAst.Body :=
  {
    argumentCount := 1,
    isUnsafe := false,
    locals := [
      Trusted.MirAst.MirTy.unit,
      (Trusted.MirAst.MirTy.ref Trusted.MirAst.Mutability.shared ty_11)
    ],
    basicBlocks := [
      ({
        statements := [
          (Trusted.MirAst.StatementKind.assign (Trusted.MirAst.Place.mk 0 []) (Trusted.MirAst.Rvalue.use (Trusted.MirAst.Operand.constant (Trusted.MirAst.ConstOperand.mk Trusted.MirAst.MirTy.unit Trusted.MirAst.ConstLit.zeroSized))))
        ],
        terminator := Trusted.MirAst.TerminatorKind.return_,
        cleanup := false
      } : Trusted.MirAst.BasicBlock)
    ],
    identity := (Trusted.MirAst.stringAppend (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 114), (_root_.Char.ofNat 117), (_root_.Char.ofNat 115), (_root_.Char.ofNat 116), (_root_.Char.ofNat 45), (_root_.Char.ofNat 112), (_root_.Char.ofNat 97), (_root_.Char.ofNat 116), (_root_.Char.ofNat 104), (_root_.Char.ofNat 45), (_root_.Char.ofNat 118), (_root_.Char.ofNat 49), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 60), (_root_.Char.ofNat 65)])
        (_root_.String.ofList [(_root_.Char.ofNat 102), (_root_.Char.ofNat 116), (_root_.Char.ofNat 101), (_root_.Char.ofNat 114), (_root_.Char.ofNat 32), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 32), (_root_.Char.ofNat 99), (_root_.Char.ofNat 111), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 99), (_root_.Char.ofNat 109)]))
      (Trusted.MirAst.stringAppend (_root_.String.ofList [(_root_.Char.ofNat 112), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 69), (_root_.Char.ofNat 113), (_root_.Char.ofNat 62), (_root_.Char.ofNat 58), (_root_.Char.ofNat 58), (_root_.Char.ofNat 97), (_root_.Char.ofNat 115), (_root_.Char.ofNat 115), (_root_.Char.ofNat 101), (_root_.Char.ofNat 114), (_root_.Char.ofNat 116), (_root_.Char.ofNat 95), (_root_.Char.ofNat 102)])
        (_root_.String.ofList [(_root_.Char.ofNat 105), (_root_.Char.ofNat 101), (_root_.Char.ofNat 108), (_root_.Char.ofNat 100), (_root_.Char.ofNat 115), (_root_.Char.ofNat 95), (_root_.Char.ofNat 97), (_root_.Char.ofNat 114), (_root_.Char.ofNat 101), (_root_.Char.ofNat 95), (_root_.Char.ofNat 101), (_root_.Char.ofNat 113)]))),
    isExternal := false,
    abi := Trusted.MirAst.AbiKind.rust
  }

def program : Trusted.MirAst.Program :=
  {
    pointerWidthBits := 64,
    mirProfileVersion := 2,
    scope := Trusted.MirAst.VerificationScope.crate,
    entryDefId := 0,
    bodies := [
      body_0,
      body_1,
      body_2,
      body_3,
      body_4,
      body_5,
      body_6,
      body_7,
      body_8,
      body_9,
      body_10,
      body_11,
      body_12,
      body_13,
      body_14,
      body_15
    ],
    overflowChecks := false,
    panicStrategy := Trusted.MirAst.PanicStrategy.unwind,
    hasLocalPanicHandler := false
  }

end Captured

end
