/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "CellPosition"
import "AllBinaryLayer"

public class WaypointCellPositionHistory : JObject
{
public:
   BasicArrayList positionList;
   BasicArrayList layerList;

   void jfields_WaypointCellPositionHistory()
   {
    this.positionList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.layerList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   WaypointCellPositionHistory jinit_WaypointCellPositionHistory_0()
   {
      jinit_JObject_0();
      jfields_WaypointCellPositionHistory();
      return this;
   }
   virtual void add(CellPosition cellPosition, AllBinaryLayer layerInterface)
   {
        this.positionList.add(cellPosition);
        this.layerList.add(layerInterface);
   }
   virtual void addList(BasicArrayList list, AllBinaryLayer layerInterface)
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
   virtual void removeLayer(AllBinaryLayer layerInterface)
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

WaypointCellPositionHistory WaypointCellPositionHistory_SINGLETON;

void WaypointCellPositionHistory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WaypointCellPositionHistory_SINGLETON = (WaypointCellPositionHistory { }).jinit_WaypointCellPositionHistory_0();
}

WaypointCellPositionHistory WaypointCellPositionHistory_getInstance()
{
        return (WaypointCellPositionHistory_jclinit(), WaypointCellPositionHistory_SINGLETON);
}


