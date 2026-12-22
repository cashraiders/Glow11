extension FoundryCatalog {
    static func registeredVariants() -> [FoundryCatalogItem] {
        [
            sofaVariants(),
            chairVariants(),
            benchVariants(),
            stoolVariants(),
            diningTableVariants(),
            sideTableVariants(),
            coffeeTableVariants(),
            deskVariants(),
            bedVariants(),
            consoleVariants(),
            shelfVariants(),
            cabinetVariants(),
            wardrobeVariants(),
            plinthVariants(),
            planterVariants(),
            treeVariants(),
            floorLampVariants(),
            pendantVariants(),
            tableLampVariants(),
            rugVariants(),
            screenVariants(),
            sculptureVariants(),
            vaseVariants(),
            bowlVariants(),
            ottomanVariants(),
            mirrorVariants(),
            pictureVariants(),
            bookStackVariants(),
            coatStandVariants(),
            fireplaceVariants(),
        ].flatMap { $0 }
    }
}

private extension FoundryCatalog {
    static func sofaVariants() -> [FoundryCatalogItem] {
        [
            sofaChalk(), sofaCream(), sofaLinen(), sofaSand(),
            sofaTravertine(), sofaConcrete(), sofaSlate(), sofaCharcoal(),
            sofaBasalt(), sofaOak(), sofaWalnut(), sofaAsh(),
            sofaTeak(), sofaCopper(), sofaBrass(), sofaSteel(),
            sofaRust(), sofaAmber(), sofaOchre(), sofaOlive(),
            sofaSage(), sofaIndigo(), sofaTerracotta(), sofaPlum(),
        ]
    }

    static func sofaChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .chalk)
    }

    static func sofaCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .cream)
    }

    static func sofaLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .linen)
    }

    static func sofaSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .sand)
    }

    static func sofaTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .travertine)
    }

    static func sofaConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .concrete)
    }

    static func sofaSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .slate)
    }

    static func sofaCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .charcoal)
    }

    static func sofaBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .basalt)
    }

    static func sofaOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .oak)
    }

    static func sofaWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .walnut)
    }

    static func sofaAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .ash)
    }

    static func sofaTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .teak)
    }

    static func sofaCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .copper)
    }

    static func sofaBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .brass)
    }

    static func sofaSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .steel)
    }

    static func sofaRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .rust)
    }

    static func sofaAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .amber)
    }

    static func sofaOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .ochre)
    }

    static func sofaOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .olive)
    }

    static func sofaSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .sage)
    }

    static func sofaIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .indigo)
    }

    static func sofaTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .terracotta)
    }

    static func sofaPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sofa, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func chairVariants() -> [FoundryCatalogItem] {
        [
            chairChalk(), chairCream(), chairLinen(), chairSand(),
            chairTravertine(), chairConcrete(), chairSlate(), chairCharcoal(),
            chairBasalt(), chairOak(), chairWalnut(), chairAsh(),
            chairTeak(), chairCopper(), chairBrass(), chairSteel(),
            chairRust(), chairAmber(), chairOchre(), chairOlive(),
            chairSage(), chairIndigo(), chairTerracotta(), chairPlum(),
        ]
    }

    static func chairChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .chalk)
    }

    static func chairCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .cream)
    }

    static func chairLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .linen)
    }

    static func chairSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .sand)
    }

    static func chairTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .travertine)
    }

    static func chairConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .concrete)
    }

    static func chairSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .slate)
    }

    static func chairCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .charcoal)
    }

    static func chairBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .basalt)
    }

    static func chairOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .oak)
    }

    static func chairWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .walnut)
    }

    static func chairAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .ash)
    }

    static func chairTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .teak)
    }

    static func chairCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .copper)
    }

    static func chairBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .brass)
    }

    static func chairSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .steel)
    }

    static func chairRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .rust)
    }

    static func chairAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .amber)
    }

    static func chairOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .ochre)
    }

    static func chairOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .olive)
    }

    static func chairSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .sage)
    }

    static func chairIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .indigo)
    }

    static func chairTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .terracotta)
    }

    static func chairPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .chair, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func benchVariants() -> [FoundryCatalogItem] {
        [
            benchChalk(), benchCream(), benchLinen(), benchSand(),
            benchTravertine(), benchConcrete(), benchSlate(), benchCharcoal(),
            benchBasalt(), benchOak(), benchWalnut(), benchAsh(),
            benchTeak(), benchCopper(), benchBrass(), benchSteel(),
            benchRust(), benchAmber(), benchOchre(), benchOlive(),
            benchSage(), benchIndigo(), benchTerracotta(), benchPlum(),
        ]
    }

    static func benchChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .chalk)
    }

    static func benchCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .cream)
    }

    static func benchLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .linen)
    }

    static func benchSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .sand)
    }

    static func benchTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .travertine)
    }

    static func benchConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .concrete)
    }

    static func benchSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .slate)
    }

    static func benchCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .charcoal)
    }

    static func benchBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .basalt)
    }

    static func benchOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .oak)
    }

    static func benchWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .walnut)
    }

    static func benchAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .ash)
    }

    static func benchTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .teak)
    }

    static func benchCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .copper)
    }

    static func benchBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .brass)
    }

    static func benchSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .steel)
    }

    static func benchRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .rust)
    }

    static func benchAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .amber)
    }

    static func benchOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .ochre)
    }

    static func benchOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .olive)
    }

    static func benchSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .sage)
    }

    static func benchIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .indigo)
    }

    static func benchTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .terracotta)
    }

    static func benchPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bench, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func stoolVariants() -> [FoundryCatalogItem] {
        [
            stoolChalk(), stoolCream(), stoolLinen(), stoolSand(),
            stoolTravertine(), stoolConcrete(), stoolSlate(), stoolCharcoal(),
            stoolBasalt(), stoolOak(), stoolWalnut(), stoolAsh(),
            stoolTeak(), stoolCopper(), stoolBrass(), stoolSteel(),
            stoolRust(), stoolAmber(), stoolOchre(), stoolOlive(),
            stoolSage(), stoolIndigo(), stoolTerracotta(), stoolPlum(),
        ]
    }

    static func stoolChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .chalk)
    }

    static func stoolCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .cream)
    }

    static func stoolLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .linen)
    }

    static func stoolSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .sand)
    }

    static func stoolTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .travertine)
    }

    static func stoolConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .concrete)
    }

    static func stoolSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .slate)
    }

    static func stoolCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .charcoal)
    }

    static func stoolBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .basalt)
    }

    static func stoolOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .oak)
    }

    static func stoolWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .walnut)
    }

    static func stoolAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .ash)
    }

    static func stoolTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .teak)
    }

    static func stoolCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .copper)
    }

    static func stoolBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .brass)
    }

    static func stoolSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .steel)
    }

    static func stoolRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .rust)
    }

    static func stoolAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .amber)
    }

    static func stoolOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .ochre)
    }

    static func stoolOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .olive)
    }

    static func stoolSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .sage)
    }

    static func stoolIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .indigo)
    }

    static func stoolTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .terracotta)
    }

    static func stoolPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .stool, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func diningTableVariants() -> [FoundryCatalogItem] {
        [
            diningTableChalk(), diningTableCream(), diningTableLinen(), diningTableSand(),
            diningTableTravertine(), diningTableConcrete(), diningTableSlate(), diningTableCharcoal(),
            diningTableBasalt(), diningTableOak(), diningTableWalnut(), diningTableAsh(),
            diningTableTeak(), diningTableCopper(), diningTableBrass(), diningTableSteel(),
            diningTableRust(), diningTableAmber(), diningTableOchre(), diningTableOlive(),
            diningTableSage(), diningTableIndigo(), diningTableTerracotta(), diningTablePlum(),
        ]
    }

    static func diningTableChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .chalk)
    }

    static func diningTableCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .cream)
    }

    static func diningTableLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .linen)
    }

    static func diningTableSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .sand)
    }

    static func diningTableTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .travertine)
    }

    static func diningTableConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .concrete)
    }

    static func diningTableSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .slate)
    }

    static func diningTableCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .charcoal)
    }

    static func diningTableBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .basalt)
    }

    static func diningTableOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .oak)
    }

    static func diningTableWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .walnut)
    }

    static func diningTableAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .ash)
    }

    static func diningTableTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .teak)
    }

    static func diningTableCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .copper)
    }

    static func diningTableBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .brass)
    }

    static func diningTableSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .steel)
    }

    static func diningTableRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .rust)
    }

    static func diningTableAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .amber)
    }

    static func diningTableOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .ochre)
    }

    static func diningTableOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .olive)
    }

    static func diningTableSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .sage)
    }

    static func diningTableIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .indigo)
    }

    static func diningTableTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .terracotta)
    }

    static func diningTablePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .diningTable, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func sideTableVariants() -> [FoundryCatalogItem] {
        [
            sideTableChalk(), sideTableCream(), sideTableLinen(), sideTableSand(),
            sideTableTravertine(), sideTableConcrete(), sideTableSlate(), sideTableCharcoal(),
            sideTableBasalt(), sideTableOak(), sideTableWalnut(), sideTableAsh(),
            sideTableTeak(), sideTableCopper(), sideTableBrass(), sideTableSteel(),
            sideTableRust(), sideTableAmber(), sideTableOchre(), sideTableOlive(),
            sideTableSage(), sideTableIndigo(), sideTableTerracotta(), sideTablePlum(),
        ]
    }

    static func sideTableChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .chalk)
    }

    static func sideTableCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .cream)
    }

    static func sideTableLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .linen)
    }

    static func sideTableSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .sand)
    }

    static func sideTableTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .travertine)
    }

    static func sideTableConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .concrete)
    }

    static func sideTableSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .slate)
    }

    static func sideTableCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .charcoal)
    }

    static func sideTableBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .basalt)
    }

    static func sideTableOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .oak)
    }

    static func sideTableWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .walnut)
    }

    static func sideTableAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .ash)
    }

    static func sideTableTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .teak)
    }

    static func sideTableCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .copper)
    }

    static func sideTableBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .brass)
    }

    static func sideTableSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .steel)
    }

    static func sideTableRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .rust)
    }

    static func sideTableAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .amber)
    }

    static func sideTableOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .ochre)
    }

    static func sideTableOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .olive)
    }

    static func sideTableSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .sage)
    }

    static func sideTableIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .indigo)
    }

    static func sideTableTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .terracotta)
    }

    static func sideTablePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sideTable, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func coffeeTableVariants() -> [FoundryCatalogItem] {
        [
            coffeeTableChalk(), coffeeTableCream(), coffeeTableLinen(), coffeeTableSand(),
            coffeeTableTravertine(), coffeeTableConcrete(), coffeeTableSlate(), coffeeTableCharcoal(),
            coffeeTableBasalt(), coffeeTableOak(), coffeeTableWalnut(), coffeeTableAsh(),
            coffeeTableTeak(), coffeeTableCopper(), coffeeTableBrass(), coffeeTableSteel(),
            coffeeTableRust(), coffeeTableAmber(), coffeeTableOchre(), coffeeTableOlive(),
            coffeeTableSage(), coffeeTableIndigo(), coffeeTableTerracotta(), coffeeTablePlum(),
        ]
    }

    static func coffeeTableChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .chalk)
    }

    static func coffeeTableCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .cream)
    }

    static func coffeeTableLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .linen)
    }

    static func coffeeTableSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .sand)
    }

    static func coffeeTableTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .travertine)
    }

    static func coffeeTableConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .concrete)
    }

    static func coffeeTableSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .slate)
    }

    static func coffeeTableCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .charcoal)
    }

    static func coffeeTableBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .basalt)
    }

    static func coffeeTableOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .oak)
    }

    static func coffeeTableWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .walnut)
    }

    static func coffeeTableAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .ash)
    }

    static func coffeeTableTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .teak)
    }

    static func coffeeTableCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .copper)
    }

    static func coffeeTableBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .brass)
    }

    static func coffeeTableSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .steel)
    }

    static func coffeeTableRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .rust)
    }

    static func coffeeTableAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .amber)
    }

    static func coffeeTableOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .ochre)
    }

    static func coffeeTableOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .olive)
    }

    static func coffeeTableSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .sage)
    }

    static func coffeeTableIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .indigo)
    }

    static func coffeeTableTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .terracotta)
    }

    static func coffeeTablePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coffeeTable, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func deskVariants() -> [FoundryCatalogItem] {
        [
            deskChalk(), deskCream(), deskLinen(), deskSand(),
            deskTravertine(), deskConcrete(), deskSlate(), deskCharcoal(),
            deskBasalt(), deskOak(), deskWalnut(), deskAsh(),
            deskTeak(), deskCopper(), deskBrass(), deskSteel(),
            deskRust(), deskAmber(), deskOchre(), deskOlive(),
            deskSage(), deskIndigo(), deskTerracotta(), deskPlum(),
        ]
    }

    static func deskChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .chalk)
    }

    static func deskCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .cream)
    }

    static func deskLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .linen)
    }

    static func deskSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .sand)
    }

    static func deskTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .travertine)
    }

    static func deskConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .concrete)
    }

    static func deskSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .slate)
    }

    static func deskCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .charcoal)
    }

    static func deskBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .basalt)
    }

    static func deskOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .oak)
    }

    static func deskWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .walnut)
    }

    static func deskAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .ash)
    }

    static func deskTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .teak)
    }

    static func deskCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .copper)
    }

    static func deskBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .brass)
    }

    static func deskSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .steel)
    }

    static func deskRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .rust)
    }

    static func deskAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .amber)
    }

    static func deskOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .ochre)
    }

    static func deskOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .olive)
    }

    static func deskSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .sage)
    }

    static func deskIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .indigo)
    }

    static func deskTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .terracotta)
    }

    static func deskPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .desk, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func bedVariants() -> [FoundryCatalogItem] {
        [
            bedChalk(), bedCream(), bedLinen(), bedSand(),
            bedTravertine(), bedConcrete(), bedSlate(), bedCharcoal(),
            bedBasalt(), bedOak(), bedWalnut(), bedAsh(),
            bedTeak(), bedCopper(), bedBrass(), bedSteel(),
            bedRust(), bedAmber(), bedOchre(), bedOlive(),
            bedSage(), bedIndigo(), bedTerracotta(), bedPlum(),
        ]
    }

    static func bedChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .chalk)
    }

    static func bedCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .cream)
    }

    static func bedLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .linen)
    }

    static func bedSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .sand)
    }

    static func bedTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .travertine)
    }

    static func bedConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .concrete)
    }

    static func bedSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .slate)
    }

    static func bedCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .charcoal)
    }

    static func bedBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .basalt)
    }

    static func bedOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .oak)
    }

    static func bedWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .walnut)
    }

    static func bedAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .ash)
    }

    static func bedTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .teak)
    }

    static func bedCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .copper)
    }

    static func bedBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .brass)
    }

    static func bedSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .steel)
    }

    static func bedRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .rust)
    }

    static func bedAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .amber)
    }

    static func bedOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .ochre)
    }

    static func bedOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .olive)
    }

    static func bedSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .sage)
    }

    static func bedIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .indigo)
    }

    static func bedTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .terracotta)
    }

    static func bedPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bed, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func consoleVariants() -> [FoundryCatalogItem] {
        [
            consoleChalk(), consoleCream(), consoleLinen(), consoleSand(),
            consoleTravertine(), consoleConcrete(), consoleSlate(), consoleCharcoal(),
            consoleBasalt(), consoleOak(), consoleWalnut(), consoleAsh(),
            consoleTeak(), consoleCopper(), consoleBrass(), consoleSteel(),
            consoleRust(), consoleAmber(), consoleOchre(), consoleOlive(),
            consoleSage(), consoleIndigo(), consoleTerracotta(), consolePlum(),
        ]
    }

    static func consoleChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .chalk)
    }

    static func consoleCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .cream)
    }

    static func consoleLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .linen)
    }

    static func consoleSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .sand)
    }

    static func consoleTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .travertine)
    }

    static func consoleConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .concrete)
    }

    static func consoleSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .slate)
    }

    static func consoleCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .charcoal)
    }

    static func consoleBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .basalt)
    }

    static func consoleOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .oak)
    }

    static func consoleWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .walnut)
    }

    static func consoleAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .ash)
    }

    static func consoleTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .teak)
    }

    static func consoleCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .copper)
    }

    static func consoleBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .brass)
    }

    static func consoleSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .steel)
    }

    static func consoleRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .rust)
    }

    static func consoleAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .amber)
    }

    static func consoleOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .ochre)
    }

    static func consoleOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .olive)
    }

    static func consoleSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .sage)
    }

    static func consoleIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .indigo)
    }

    static func consoleTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .terracotta)
    }

    static func consolePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .console, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func shelfVariants() -> [FoundryCatalogItem] {
        [
            shelfChalk(), shelfCream(), shelfLinen(), shelfSand(),
            shelfTravertine(), shelfConcrete(), shelfSlate(), shelfCharcoal(),
            shelfBasalt(), shelfOak(), shelfWalnut(), shelfAsh(),
            shelfTeak(), shelfCopper(), shelfBrass(), shelfSteel(),
            shelfRust(), shelfAmber(), shelfOchre(), shelfOlive(),
            shelfSage(), shelfIndigo(), shelfTerracotta(), shelfPlum(),
        ]
    }

    static func shelfChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .chalk)
    }

    static func shelfCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .cream)
    }

    static func shelfLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .linen)
    }

    static func shelfSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .sand)
    }

    static func shelfTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .travertine)
    }

    static func shelfConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .concrete)
    }

    static func shelfSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .slate)
    }

    static func shelfCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .charcoal)
    }

    static func shelfBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .basalt)
    }

    static func shelfOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .oak)
    }

    static func shelfWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .walnut)
    }

    static func shelfAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .ash)
    }

    static func shelfTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .teak)
    }

    static func shelfCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .copper)
    }

    static func shelfBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .brass)
    }

    static func shelfSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .steel)
    }

    static func shelfRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .rust)
    }

    static func shelfAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .amber)
    }

    static func shelfOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .ochre)
    }

    static func shelfOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .olive)
    }

    static func shelfSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .sage)
    }

    static func shelfIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .indigo)
    }

    static func shelfTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .terracotta)
    }

    static func shelfPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .shelf, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func cabinetVariants() -> [FoundryCatalogItem] {
        [
            cabinetChalk(), cabinetCream(), cabinetLinen(), cabinetSand(),
            cabinetTravertine(), cabinetConcrete(), cabinetSlate(), cabinetCharcoal(),
            cabinetBasalt(), cabinetOak(), cabinetWalnut(), cabinetAsh(),
            cabinetTeak(), cabinetCopper(), cabinetBrass(), cabinetSteel(),
            cabinetRust(), cabinetAmber(), cabinetOchre(), cabinetOlive(),
            cabinetSage(), cabinetIndigo(), cabinetTerracotta(), cabinetPlum(),
        ]
    }

    static func cabinetChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .chalk)
    }

    static func cabinetCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .cream)
    }

    static func cabinetLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .linen)
    }

    static func cabinetSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .sand)
    }

    static func cabinetTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .travertine)
    }

    static func cabinetConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .concrete)
    }

    static func cabinetSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .slate)
    }

    static func cabinetCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .charcoal)
    }

    static func cabinetBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .basalt)
    }

    static func cabinetOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .oak)
    }

    static func cabinetWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .walnut)
    }

    static func cabinetAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .ash)
    }

    static func cabinetTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .teak)
    }

    static func cabinetCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .copper)
    }

    static func cabinetBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .brass)
    }

    static func cabinetSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .steel)
    }

    static func cabinetRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .rust)
    }

    static func cabinetAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .amber)
    }

    static func cabinetOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .ochre)
    }

    static func cabinetOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .olive)
    }

    static func cabinetSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .sage)
    }

    static func cabinetIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .indigo)
    }

    static func cabinetTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .terracotta)
    }

    static func cabinetPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .cabinet, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func wardrobeVariants() -> [FoundryCatalogItem] {
        [
            wardrobeChalk(), wardrobeCream(), wardrobeLinen(), wardrobeSand(),
            wardrobeTravertine(), wardrobeConcrete(), wardrobeSlate(), wardrobeCharcoal(),
            wardrobeBasalt(), wardrobeOak(), wardrobeWalnut(), wardrobeAsh(),
            wardrobeTeak(), wardrobeCopper(), wardrobeBrass(), wardrobeSteel(),
            wardrobeRust(), wardrobeAmber(), wardrobeOchre(), wardrobeOlive(),
            wardrobeSage(), wardrobeIndigo(), wardrobeTerracotta(), wardrobePlum(),
        ]
    }

    static func wardrobeChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .chalk)
    }

    static func wardrobeCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .cream)
    }

    static func wardrobeLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .linen)
    }

    static func wardrobeSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .sand)
    }

    static func wardrobeTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .travertine)
    }

    static func wardrobeConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .concrete)
    }

    static func wardrobeSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .slate)
    }

    static func wardrobeCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .charcoal)
    }

    static func wardrobeBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .basalt)
    }

    static func wardrobeOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .oak)
    }

    static func wardrobeWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .walnut)
    }

    static func wardrobeAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .ash)
    }

    static func wardrobeTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .teak)
    }

    static func wardrobeCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .copper)
    }

    static func wardrobeBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .brass)
    }

    static func wardrobeSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .steel)
    }

    static func wardrobeRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .rust)
    }

    static func wardrobeAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .amber)
    }

    static func wardrobeOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .ochre)
    }

    static func wardrobeOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .olive)
    }

    static func wardrobeSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .sage)
    }

    static func wardrobeIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .indigo)
    }

    static func wardrobeTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .terracotta)
    }

    static func wardrobePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .wardrobe, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func plinthVariants() -> [FoundryCatalogItem] {
        [
            plinthChalk(), plinthCream(), plinthLinen(), plinthSand(),
            plinthTravertine(), plinthConcrete(), plinthSlate(), plinthCharcoal(),
            plinthBasalt(), plinthOak(), plinthWalnut(), plinthAsh(),
            plinthTeak(), plinthCopper(), plinthBrass(), plinthSteel(),
            plinthRust(), plinthAmber(), plinthOchre(), plinthOlive(),
            plinthSage(), plinthIndigo(), plinthTerracotta(), plinthPlum(),
        ]
    }

    static func plinthChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .chalk)
    }

    static func plinthCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .cream)
    }

    static func plinthLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .linen)
    }

    static func plinthSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .sand)
    }

    static func plinthTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .travertine)
    }

    static func plinthConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .concrete)
    }

    static func plinthSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .slate)
    }

    static func plinthCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .charcoal)
    }

    static func plinthBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .basalt)
    }

    static func plinthOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .oak)
    }

    static func plinthWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .walnut)
    }

    static func plinthAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .ash)
    }

    static func plinthTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .teak)
    }

    static func plinthCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .copper)
    }

    static func plinthBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .brass)
    }

    static func plinthSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .steel)
    }

    static func plinthRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .rust)
    }

    static func plinthAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .amber)
    }

    static func plinthOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .ochre)
    }

    static func plinthOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .olive)
    }

    static func plinthSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .sage)
    }

    static func plinthIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .indigo)
    }

    static func plinthTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .terracotta)
    }

    static func plinthPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .plinth, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func planterVariants() -> [FoundryCatalogItem] {
        [
            planterChalk(), planterCream(), planterLinen(), planterSand(),
            planterTravertine(), planterConcrete(), planterSlate(), planterCharcoal(),
            planterBasalt(), planterOak(), planterWalnut(), planterAsh(),
            planterTeak(), planterCopper(), planterBrass(), planterSteel(),
            planterRust(), planterAmber(), planterOchre(), planterOlive(),
            planterSage(), planterIndigo(), planterTerracotta(), planterPlum(),
        ]
    }

    static func planterChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .chalk)
    }

    static func planterCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .cream)
    }

    static func planterLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .linen)
    }

    static func planterSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .sand)
    }

    static func planterTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .travertine)
    }

    static func planterConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .concrete)
    }

    static func planterSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .slate)
    }

    static func planterCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .charcoal)
    }

    static func planterBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .basalt)
    }

    static func planterOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .oak)
    }

    static func planterWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .walnut)
    }

    static func planterAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .ash)
    }

    static func planterTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .teak)
    }

    static func planterCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .copper)
    }

    static func planterBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .brass)
    }

    static func planterSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .steel)
    }

    static func planterRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .rust)
    }

    static func planterAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .amber)
    }

    static func planterOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .ochre)
    }

    static func planterOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .olive)
    }

    static func planterSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .sage)
    }

    static func planterIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .indigo)
    }

    static func planterTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .terracotta)
    }

    static func planterPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .planter, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func treeVariants() -> [FoundryCatalogItem] {
        [
            treeChalk(), treeCream(), treeLinen(), treeSand(),
            treeTravertine(), treeConcrete(), treeSlate(), treeCharcoal(),
            treeBasalt(), treeOak(), treeWalnut(), treeAsh(),
            treeTeak(), treeCopper(), treeBrass(), treeSteel(),
            treeRust(), treeAmber(), treeOchre(), treeOlive(),
            treeSage(), treeIndigo(), treeTerracotta(), treePlum(),
        ]
    }

    static func treeChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .chalk)
    }

    static func treeCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .cream)
    }

    static func treeLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .linen)
    }

    static func treeSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .sand)
    }

    static func treeTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .travertine)
    }

    static func treeConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .concrete)
    }

    static func treeSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .slate)
    }

    static func treeCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .charcoal)
    }

    static func treeBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .basalt)
    }

    static func treeOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .oak)
    }

    static func treeWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .walnut)
    }

    static func treeAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .ash)
    }

    static func treeTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .teak)
    }

    static func treeCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .copper)
    }

    static func treeBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .brass)
    }

    static func treeSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .steel)
    }

    static func treeRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .rust)
    }

    static func treeAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .amber)
    }

    static func treeOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .ochre)
    }

    static func treeOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .olive)
    }

    static func treeSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .sage)
    }

    static func treeIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .indigo)
    }

    static func treeTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .terracotta)
    }

    static func treePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tree, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func floorLampVariants() -> [FoundryCatalogItem] {
        [
            floorLampChalk(), floorLampCream(), floorLampLinen(), floorLampSand(),
            floorLampTravertine(), floorLampConcrete(), floorLampSlate(), floorLampCharcoal(),
            floorLampBasalt(), floorLampOak(), floorLampWalnut(), floorLampAsh(),
            floorLampTeak(), floorLampCopper(), floorLampBrass(), floorLampSteel(),
            floorLampRust(), floorLampAmber(), floorLampOchre(), floorLampOlive(),
            floorLampSage(), floorLampIndigo(), floorLampTerracotta(), floorLampPlum(),
        ]
    }

    static func floorLampChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .chalk)
    }

    static func floorLampCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .cream)
    }

    static func floorLampLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .linen)
    }

    static func floorLampSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .sand)
    }

    static func floorLampTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .travertine)
    }

    static func floorLampConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .concrete)
    }

    static func floorLampSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .slate)
    }

    static func floorLampCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .charcoal)
    }

    static func floorLampBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .basalt)
    }

    static func floorLampOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .oak)
    }

    static func floorLampWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .walnut)
    }

    static func floorLampAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .ash)
    }

    static func floorLampTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .teak)
    }

    static func floorLampCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .copper)
    }

    static func floorLampBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .brass)
    }

    static func floorLampSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .steel)
    }

    static func floorLampRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .rust)
    }

    static func floorLampAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .amber)
    }

    static func floorLampOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .ochre)
    }

    static func floorLampOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .olive)
    }

    static func floorLampSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .sage)
    }

    static func floorLampIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .indigo)
    }

    static func floorLampTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .terracotta)
    }

    static func floorLampPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .floorLamp, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func pendantVariants() -> [FoundryCatalogItem] {
        [
            pendantChalk(), pendantCream(), pendantLinen(), pendantSand(),
            pendantTravertine(), pendantConcrete(), pendantSlate(), pendantCharcoal(),
            pendantBasalt(), pendantOak(), pendantWalnut(), pendantAsh(),
            pendantTeak(), pendantCopper(), pendantBrass(), pendantSteel(),
            pendantRust(), pendantAmber(), pendantOchre(), pendantOlive(),
            pendantSage(), pendantIndigo(), pendantTerracotta(), pendantPlum(),
        ]
    }

    static func pendantChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .chalk)
    }

    static func pendantCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .cream)
    }

    static func pendantLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .linen)
    }

    static func pendantSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .sand)
    }

    static func pendantTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .travertine)
    }

    static func pendantConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .concrete)
    }

    static func pendantSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .slate)
    }

    static func pendantCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .charcoal)
    }

    static func pendantBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .basalt)
    }

    static func pendantOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .oak)
    }

    static func pendantWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .walnut)
    }

    static func pendantAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .ash)
    }

    static func pendantTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .teak)
    }

    static func pendantCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .copper)
    }

    static func pendantBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .brass)
    }

    static func pendantSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .steel)
    }

    static func pendantRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .rust)
    }

    static func pendantAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .amber)
    }

    static func pendantOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .ochre)
    }

    static func pendantOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .olive)
    }

    static func pendantSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .sage)
    }

    static func pendantIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .indigo)
    }

    static func pendantTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .terracotta)
    }

    static func pendantPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .pendant, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func tableLampVariants() -> [FoundryCatalogItem] {
        [
            tableLampChalk(), tableLampCream(), tableLampLinen(), tableLampSand(),
            tableLampTravertine(), tableLampConcrete(), tableLampSlate(), tableLampCharcoal(),
            tableLampBasalt(), tableLampOak(), tableLampWalnut(), tableLampAsh(),
            tableLampTeak(), tableLampCopper(), tableLampBrass(), tableLampSteel(),
            tableLampRust(), tableLampAmber(), tableLampOchre(), tableLampOlive(),
            tableLampSage(), tableLampIndigo(), tableLampTerracotta(), tableLampPlum(),
        ]
    }

    static func tableLampChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .chalk)
    }

    static func tableLampCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .cream)
    }

    static func tableLampLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .linen)
    }

    static func tableLampSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .sand)
    }

    static func tableLampTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .travertine)
    }

    static func tableLampConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .concrete)
    }

    static func tableLampSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .slate)
    }

    static func tableLampCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .charcoal)
    }

    static func tableLampBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .basalt)
    }

    static func tableLampOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .oak)
    }

    static func tableLampWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .walnut)
    }

    static func tableLampAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .ash)
    }

    static func tableLampTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .teak)
    }

    static func tableLampCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .copper)
    }

    static func tableLampBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .brass)
    }

    static func tableLampSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .steel)
    }

    static func tableLampRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .rust)
    }

    static func tableLampAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .amber)
    }

    static func tableLampOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .ochre)
    }

    static func tableLampOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .olive)
    }

    static func tableLampSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .sage)
    }

    static func tableLampIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .indigo)
    }

    static func tableLampTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .terracotta)
    }

    static func tableLampPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .tableLamp, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func rugVariants() -> [FoundryCatalogItem] {
        [
            rugChalk(), rugCream(), rugLinen(), rugSand(),
            rugTravertine(), rugConcrete(), rugSlate(), rugCharcoal(),
            rugBasalt(), rugOak(), rugWalnut(), rugAsh(),
            rugTeak(), rugCopper(), rugBrass(), rugSteel(),
            rugRust(), rugAmber(), rugOchre(), rugOlive(),
            rugSage(), rugIndigo(), rugTerracotta(), rugPlum(),
        ]
    }

    static func rugChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .chalk)
    }

    static func rugCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .cream)
    }

    static func rugLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .linen)
    }

    static func rugSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .sand)
    }

    static func rugTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .travertine)
    }

    static func rugConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .concrete)
    }

    static func rugSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .slate)
    }

    static func rugCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .charcoal)
    }

    static func rugBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .basalt)
    }

    static func rugOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .oak)
    }

    static func rugWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .walnut)
    }

    static func rugAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .ash)
    }

    static func rugTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .teak)
    }

    static func rugCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .copper)
    }

    static func rugBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .brass)
    }

    static func rugSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .steel)
    }

    static func rugRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .rust)
    }

    static func rugAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .amber)
    }

    static func rugOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .ochre)
    }

    static func rugOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .olive)
    }

    static func rugSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .sage)
    }

    static func rugIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .indigo)
    }

    static func rugTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .terracotta)
    }

    static func rugPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .rug, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func screenVariants() -> [FoundryCatalogItem] {
        [
            screenChalk(), screenCream(), screenLinen(), screenSand(),
            screenTravertine(), screenConcrete(), screenSlate(), screenCharcoal(),
            screenBasalt(), screenOak(), screenWalnut(), screenAsh(),
            screenTeak(), screenCopper(), screenBrass(), screenSteel(),
            screenRust(), screenAmber(), screenOchre(), screenOlive(),
            screenSage(), screenIndigo(), screenTerracotta(), screenPlum(),
        ]
    }

    static func screenChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .chalk)
    }

    static func screenCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .cream)
    }

    static func screenLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .linen)
    }

    static func screenSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .sand)
    }

    static func screenTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .travertine)
    }

    static func screenConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .concrete)
    }

    static func screenSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .slate)
    }

    static func screenCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .charcoal)
    }

    static func screenBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .basalt)
    }

    static func screenOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .oak)
    }

    static func screenWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .walnut)
    }

    static func screenAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .ash)
    }

    static func screenTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .teak)
    }

    static func screenCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .copper)
    }

    static func screenBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .brass)
    }

    static func screenSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .steel)
    }

    static func screenRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .rust)
    }

    static func screenAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .amber)
    }

    static func screenOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .ochre)
    }

    static func screenOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .olive)
    }

    static func screenSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .sage)
    }

    static func screenIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .indigo)
    }

    static func screenTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .terracotta)
    }

    static func screenPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .screen, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func sculptureVariants() -> [FoundryCatalogItem] {
        [
            sculptureChalk(), sculptureCream(), sculptureLinen(), sculptureSand(),
            sculptureTravertine(), sculptureConcrete(), sculptureSlate(), sculptureCharcoal(),
            sculptureBasalt(), sculptureOak(), sculptureWalnut(), sculptureAsh(),
            sculptureTeak(), sculptureCopper(), sculptureBrass(), sculptureSteel(),
            sculptureRust(), sculptureAmber(), sculptureOchre(), sculptureOlive(),
            sculptureSage(), sculptureIndigo(), sculptureTerracotta(), sculpturePlum(),
        ]
    }

    static func sculptureChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .chalk)
    }

    static func sculptureCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .cream)
    }

    static func sculptureLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .linen)
    }

    static func sculptureSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .sand)
    }

    static func sculptureTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .travertine)
    }

    static func sculptureConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .concrete)
    }

    static func sculptureSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .slate)
    }

    static func sculptureCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .charcoal)
    }

    static func sculptureBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .basalt)
    }

    static func sculptureOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .oak)
    }

    static func sculptureWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .walnut)
    }

    static func sculptureAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .ash)
    }

    static func sculptureTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .teak)
    }

    static func sculptureCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .copper)
    }

    static func sculptureBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .brass)
    }

    static func sculptureSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .steel)
    }

    static func sculptureRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .rust)
    }

    static func sculptureAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .amber)
    }

    static func sculptureOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .ochre)
    }

    static func sculptureOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .olive)
    }

    static func sculptureSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .sage)
    }

    static func sculptureIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .indigo)
    }

    static func sculptureTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .terracotta)
    }

    static func sculpturePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .sculpture, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func vaseVariants() -> [FoundryCatalogItem] {
        [
            vaseChalk(), vaseCream(), vaseLinen(), vaseSand(),
            vaseTravertine(), vaseConcrete(), vaseSlate(), vaseCharcoal(),
            vaseBasalt(), vaseOak(), vaseWalnut(), vaseAsh(),
            vaseTeak(), vaseCopper(), vaseBrass(), vaseSteel(),
            vaseRust(), vaseAmber(), vaseOchre(), vaseOlive(),
            vaseSage(), vaseIndigo(), vaseTerracotta(), vasePlum(),
        ]
    }

    static func vaseChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .chalk)
    }

    static func vaseCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .cream)
    }

    static func vaseLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .linen)
    }

    static func vaseSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .sand)
    }

    static func vaseTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .travertine)
    }

    static func vaseConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .concrete)
    }

    static func vaseSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .slate)
    }

    static func vaseCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .charcoal)
    }

    static func vaseBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .basalt)
    }

    static func vaseOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .oak)
    }

    static func vaseWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .walnut)
    }

    static func vaseAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .ash)
    }

    static func vaseTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .teak)
    }

    static func vaseCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .copper)
    }

    static func vaseBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .brass)
    }

    static func vaseSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .steel)
    }

    static func vaseRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .rust)
    }

    static func vaseAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .amber)
    }

    static func vaseOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .ochre)
    }

    static func vaseOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .olive)
    }

    static func vaseSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .sage)
    }

    static func vaseIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .indigo)
    }

    static func vaseTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .terracotta)
    }

    static func vasePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .vase, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func bowlVariants() -> [FoundryCatalogItem] {
        [
            bowlChalk(), bowlCream(), bowlLinen(), bowlSand(),
            bowlTravertine(), bowlConcrete(), bowlSlate(), bowlCharcoal(),
            bowlBasalt(), bowlOak(), bowlWalnut(), bowlAsh(),
            bowlTeak(), bowlCopper(), bowlBrass(), bowlSteel(),
            bowlRust(), bowlAmber(), bowlOchre(), bowlOlive(),
            bowlSage(), bowlIndigo(), bowlTerracotta(), bowlPlum(),
        ]
    }

    static func bowlChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .chalk)
    }

    static func bowlCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .cream)
    }

    static func bowlLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .linen)
    }

    static func bowlSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .sand)
    }

    static func bowlTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .travertine)
    }

    static func bowlConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .concrete)
    }

    static func bowlSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .slate)
    }

    static func bowlCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .charcoal)
    }

    static func bowlBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .basalt)
    }

    static func bowlOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .oak)
    }

    static func bowlWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .walnut)
    }

    static func bowlAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .ash)
    }

    static func bowlTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .teak)
    }

    static func bowlCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .copper)
    }

    static func bowlBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .brass)
    }

    static func bowlSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .steel)
    }

    static func bowlRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .rust)
    }

    static func bowlAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .amber)
    }

    static func bowlOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .ochre)
    }

    static func bowlOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .olive)
    }

    static func bowlSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .sage)
    }

    static func bowlIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .indigo)
    }

    static func bowlTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .terracotta)
    }

    static func bowlPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bowl, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func ottomanVariants() -> [FoundryCatalogItem] {
        [
            ottomanChalk(), ottomanCream(), ottomanLinen(), ottomanSand(),
            ottomanTravertine(), ottomanConcrete(), ottomanSlate(), ottomanCharcoal(),
            ottomanBasalt(), ottomanOak(), ottomanWalnut(), ottomanAsh(),
            ottomanTeak(), ottomanCopper(), ottomanBrass(), ottomanSteel(),
            ottomanRust(), ottomanAmber(), ottomanOchre(), ottomanOlive(),
            ottomanSage(), ottomanIndigo(), ottomanTerracotta(), ottomanPlum(),
        ]
    }

    static func ottomanChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .chalk)
    }

    static func ottomanCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .cream)
    }

    static func ottomanLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .linen)
    }

    static func ottomanSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .sand)
    }

    static func ottomanTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .travertine)
    }

    static func ottomanConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .concrete)
    }

    static func ottomanSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .slate)
    }

    static func ottomanCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .charcoal)
    }

    static func ottomanBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .basalt)
    }

    static func ottomanOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .oak)
    }

    static func ottomanWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .walnut)
    }

    static func ottomanAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .ash)
    }

    static func ottomanTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .teak)
    }

    static func ottomanCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .copper)
    }

    static func ottomanBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .brass)
    }

    static func ottomanSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .steel)
    }

    static func ottomanRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .rust)
    }

    static func ottomanAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .amber)
    }

    static func ottomanOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .ochre)
    }

    static func ottomanOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .olive)
    }

    static func ottomanSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .sage)
    }

    static func ottomanIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .indigo)
    }

    static func ottomanTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .terracotta)
    }

    static func ottomanPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .ottoman, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func mirrorVariants() -> [FoundryCatalogItem] {
        [
            mirrorChalk(), mirrorCream(), mirrorLinen(), mirrorSand(),
            mirrorTravertine(), mirrorConcrete(), mirrorSlate(), mirrorCharcoal(),
            mirrorBasalt(), mirrorOak(), mirrorWalnut(), mirrorAsh(),
            mirrorTeak(), mirrorCopper(), mirrorBrass(), mirrorSteel(),
            mirrorRust(), mirrorAmber(), mirrorOchre(), mirrorOlive(),
            mirrorSage(), mirrorIndigo(), mirrorTerracotta(), mirrorPlum(),
        ]
    }

    static func mirrorChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .chalk)
    }

    static func mirrorCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .cream)
    }

    static func mirrorLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .linen)
    }

    static func mirrorSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .sand)
    }

    static func mirrorTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .travertine)
    }

    static func mirrorConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .concrete)
    }

    static func mirrorSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .slate)
    }

    static func mirrorCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .charcoal)
    }

    static func mirrorBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .basalt)
    }

    static func mirrorOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .oak)
    }

    static func mirrorWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .walnut)
    }

    static func mirrorAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .ash)
    }

    static func mirrorTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .teak)
    }

    static func mirrorCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .copper)
    }

    static func mirrorBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .brass)
    }

    static func mirrorSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .steel)
    }

    static func mirrorRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .rust)
    }

    static func mirrorAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .amber)
    }

    static func mirrorOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .ochre)
    }

    static func mirrorOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .olive)
    }

    static func mirrorSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .sage)
    }

    static func mirrorIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .indigo)
    }

    static func mirrorTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .terracotta)
    }

    static func mirrorPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .mirror, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func pictureVariants() -> [FoundryCatalogItem] {
        [
            pictureChalk(), pictureCream(), pictureLinen(), pictureSand(),
            pictureTravertine(), pictureConcrete(), pictureSlate(), pictureCharcoal(),
            pictureBasalt(), pictureOak(), pictureWalnut(), pictureAsh(),
            pictureTeak(), pictureCopper(), pictureBrass(), pictureSteel(),
            pictureRust(), pictureAmber(), pictureOchre(), pictureOlive(),
            pictureSage(), pictureIndigo(), pictureTerracotta(), picturePlum(),
        ]
    }

    static func pictureChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .chalk)
    }

    static func pictureCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .cream)
    }

    static func pictureLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .linen)
    }

    static func pictureSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .sand)
    }

    static func pictureTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .travertine)
    }

    static func pictureConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .concrete)
    }

    static func pictureSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .slate)
    }

    static func pictureCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .charcoal)
    }

    static func pictureBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .basalt)
    }

    static func pictureOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .oak)
    }

    static func pictureWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .walnut)
    }

    static func pictureAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .ash)
    }

    static func pictureTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .teak)
    }

    static func pictureCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .copper)
    }

    static func pictureBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .brass)
    }

    static func pictureSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .steel)
    }

    static func pictureRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .rust)
    }

    static func pictureAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .amber)
    }

    static func pictureOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .ochre)
    }

    static func pictureOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .olive)
    }

    static func pictureSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .sage)
    }

    static func pictureIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .indigo)
    }

    static func pictureTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .terracotta)
    }

    static func picturePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .picture, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func bookStackVariants() -> [FoundryCatalogItem] {
        [
            bookStackChalk(), bookStackCream(), bookStackLinen(), bookStackSand(),
            bookStackTravertine(), bookStackConcrete(), bookStackSlate(), bookStackCharcoal(),
            bookStackBasalt(), bookStackOak(), bookStackWalnut(), bookStackAsh(),
            bookStackTeak(), bookStackCopper(), bookStackBrass(), bookStackSteel(),
            bookStackRust(), bookStackAmber(), bookStackOchre(), bookStackOlive(),
            bookStackSage(), bookStackIndigo(), bookStackTerracotta(), bookStackPlum(),
        ]
    }

    static func bookStackChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .chalk)
    }

    static func bookStackCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .cream)
    }

    static func bookStackLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .linen)
    }

    static func bookStackSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .sand)
    }

    static func bookStackTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .travertine)
    }

    static func bookStackConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .concrete)
    }

    static func bookStackSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .slate)
    }

    static func bookStackCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .charcoal)
    }

    static func bookStackBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .basalt)
    }

    static func bookStackOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .oak)
    }

    static func bookStackWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .walnut)
    }

    static func bookStackAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .ash)
    }

    static func bookStackTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .teak)
    }

    static func bookStackCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .copper)
    }

    static func bookStackBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .brass)
    }

    static func bookStackSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .steel)
    }

    static func bookStackRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .rust)
    }

    static func bookStackAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .amber)
    }

    static func bookStackOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .ochre)
    }

    static func bookStackOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .olive)
    }

    static func bookStackSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .sage)
    }

    static func bookStackIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .indigo)
    }

    static func bookStackTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .terracotta)
    }

    static func bookStackPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .bookStack, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func coatStandVariants() -> [FoundryCatalogItem] {
        [
            coatStandChalk(), coatStandCream(), coatStandLinen(), coatStandSand(),
            coatStandTravertine(), coatStandConcrete(), coatStandSlate(), coatStandCharcoal(),
            coatStandBasalt(), coatStandOak(), coatStandWalnut(), coatStandAsh(),
            coatStandTeak(), coatStandCopper(), coatStandBrass(), coatStandSteel(),
            coatStandRust(), coatStandAmber(), coatStandOchre(), coatStandOlive(),
            coatStandSage(), coatStandIndigo(), coatStandTerracotta(), coatStandPlum(),
        ]
    }

    static func coatStandChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .chalk)
    }

    static func coatStandCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .cream)
    }

    static func coatStandLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .linen)
    }

    static func coatStandSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .sand)
    }

    static func coatStandTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .travertine)
    }

    static func coatStandConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .concrete)
    }

    static func coatStandSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .slate)
    }

    static func coatStandCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .charcoal)
    }

    static func coatStandBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .basalt)
    }

    static func coatStandOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .oak)
    }

    static func coatStandWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .walnut)
    }

    static func coatStandAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .ash)
    }

    static func coatStandTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .teak)
    }

    static func coatStandCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .copper)
    }

    static func coatStandBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .brass)
    }

    static func coatStandSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .steel)
    }

    static func coatStandRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .rust)
    }

    static func coatStandAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .amber)
    }

    static func coatStandOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .ochre)
    }

    static func coatStandOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .olive)
    }

    static func coatStandSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .sage)
    }

    static func coatStandIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .indigo)
    }

    static func coatStandTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .terracotta)
    }

    static func coatStandPlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .coatStand, finish: .plum)
    }
}

private extension FoundryCatalog {
    static func fireplaceVariants() -> [FoundryCatalogItem] {
        [
            fireplaceChalk(), fireplaceCream(), fireplaceLinen(), fireplaceSand(),
            fireplaceTravertine(), fireplaceConcrete(), fireplaceSlate(), fireplaceCharcoal(),
            fireplaceBasalt(), fireplaceOak(), fireplaceWalnut(), fireplaceAsh(),
            fireplaceTeak(), fireplaceCopper(), fireplaceBrass(), fireplaceSteel(),
            fireplaceRust(), fireplaceAmber(), fireplaceOchre(), fireplaceOlive(),
            fireplaceSage(), fireplaceIndigo(), fireplaceTerracotta(), fireplacePlum(),
        ]
    }

    static func fireplaceChalk() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .chalk)
    }

    static func fireplaceCream() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .cream)
    }

    static func fireplaceLinen() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .linen)
    }

    static func fireplaceSand() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .sand)
    }

    static func fireplaceTravertine() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .travertine)
    }

    static func fireplaceConcrete() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .concrete)
    }

    static func fireplaceSlate() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .slate)
    }

    static func fireplaceCharcoal() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .charcoal)
    }

    static func fireplaceBasalt() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .basalt)
    }

    static func fireplaceOak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .oak)
    }

    static func fireplaceWalnut() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .walnut)
    }

    static func fireplaceAsh() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .ash)
    }

    static func fireplaceTeak() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .teak)
    }

    static func fireplaceCopper() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .copper)
    }

    static func fireplaceBrass() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .brass)
    }

    static func fireplaceSteel() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .steel)
    }

    static func fireplaceRust() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .rust)
    }

    static func fireplaceAmber() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .amber)
    }

    static func fireplaceOchre() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .ochre)
    }

    static func fireplaceOlive() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .olive)
    }

    static func fireplaceSage() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .sage)
    }

    static func fireplaceIndigo() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .indigo)
    }

    static func fireplaceTerracotta() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .terracotta)
    }

    static func fireplacePlum() -> FoundryCatalogItem {
        FoundryCatalogItem(form: .fireplace, finish: .plum)
    }
}
