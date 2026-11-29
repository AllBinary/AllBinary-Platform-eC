/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CellPositionFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "CellPosition"
import "AllBinaryLayer"

public class DropCellPositionHistory : JObject
{
public:
   CellPositionFactory cellPositionFactory;
   BasicArrayList positionList;
   BasicArrayList layerList;

   void jfields_DropCellPositionHistory()
   {
    this.cellPositionFactory = CellPositionFactory_getInstance();
    this.positionList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.layerList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   DropCellPositionHistory jinit_DropCellPositionHistory_0()
   {
      jinit_JObject_0();
      jfields_DropCellPositionHistory();
      return this;
   }
   virtual void add(CellPosition cellPosition, AllBinaryLayer layerInterface)
   {
        this.positionList.add(cellPosition);
        this.layerList.add(layerInterface);
   }
   virtual void addAll(BasicArrayList list, AllBinaryLayer layerInterface)
   {
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            this.add(((CellPosition)(list.get_(index))), layerInterface);
        } }
   }
   virtual void remove(CellPosition cellPosition)
   {
        int index;
        index = this.positionList.indexOf(cellPosition);
        if (index >= 0) {
            this.positionList.removeAt(index);
            this.layerList.removeAt(index);
        }
   }
   virtual void removeAll(AllBinaryLayer layerInterface)
   {
        int index;
        index = 0;
        while (index != -1) {
            index = this.layerList.indexOf(layerInterface);
            if (index >= 0) {
                this.positionList.removeAt(index);
                this.layerList.removeAt(index);
            }
        }
   }
   virtual void clear()
   {
        this.positionList.clear();
        this.layerList.clear();
   }
   virtual bool isCellPositionWithDrop(CellPosition cellPosition)
   {
        return this.positionList.contains(cellPosition);
   }
   virtual bool anyCellPositionWithDrop(BasicArrayList list)
   {
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            if (this.isCellPositionWithDrop(((CellPosition)(list.get_(index))))) {
                return true;
            }
        } }
        return false;
   }
   virtual CellPosition getCellPositionWithDrop(BasicArrayList list)
   {
        CellPosition cellPosition;
        cellPosition = null;
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            cellPosition = ((CellPosition)(list.get_(index)));
            if (this.isCellPositionWithDrop(cellPosition)) {
                return cellPosition;
            }
        } }
        return this.cellPositionFactory.NONE;
   }
   virtual AllBinaryLayer getLayerInterface(CellPosition cellPosition)
   {
        int index;
        index = this.positionList.indexOf(cellPosition);
        if (index >= 0) {
            return ((AllBinaryLayer)(this.layerList.get_(index)));
        } else {
            return (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
        }
   }
};

DropCellPositionHistory DropCellPositionHistory_SINGLETON;

void DropCellPositionHistory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DropCellPositionHistory_SINGLETON = (DropCellPositionHistory { }).jinit_DropCellPositionHistory_0();
}

DropCellPositionHistory DropCellPositionHistory_getInstance()
{
        return (DropCellPositionHistory_jclinit(), DropCellPositionHistory_SINGLETON);
}


