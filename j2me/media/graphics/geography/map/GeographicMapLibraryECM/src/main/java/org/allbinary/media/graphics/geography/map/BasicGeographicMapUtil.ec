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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GeographicMapCellPosition"
import "Layer"
import "BasicGeographicMap"

public class BasicGeographicMapUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_BasicGeographicMapUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }

   BasicGeographicMapUtil jinit_BasicGeographicMapUtil_0()
   {
      jinit_JObject_0();
      jfields_BasicGeographicMapUtil();
      return this;
   }
   virtual int getBorderingRow(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
   {
        int LOCATION_CHANGE;
        LOCATION_CHANGE = 1;
        switch (direction) {
            case 0: {
                return oldGeographicMapCellPosition.getRow();
            }
            case 1: {
                return oldGeographicMapCellPosition.getRow();
            }
            case 2: {
                return oldGeographicMapCellPosition.getRow() + LOCATION_CHANGE;
            }
            case 3: {
                return oldGeographicMapCellPosition.getRow() - LOCATION_CHANGE;
            }
            default: {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Only Four Directions")));
            }
        }
   }
   virtual int getBorderingColumn(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
   {
        int LOCATION_CHANGE;
        LOCATION_CHANGE = 1;
        switch (direction) {
            case 0: {
                return oldGeographicMapCellPosition.getColumn() - LOCATION_CHANGE;
            }
            case 1: {
                return oldGeographicMapCellPosition.getColumn() + LOCATION_CHANGE;
            }
            case 2: {
                return oldGeographicMapCellPosition.getColumn();
            }
            case 3: {
                return oldGeographicMapCellPosition.getColumn();
            }
            default: {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Only Four Directions")));
            }
        }
   }
   virtual bool isSameCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
   {
        int fromColumn;
        int fromRow;
        int goColumn;
        int goRow;
        fromColumn = fromGeographicMapCellPosition.getColumn();
        fromRow = fromGeographicMapCellPosition.getRow();
        goColumn = toGeographicMapCellPosition.getColumn();
        goRow = toGeographicMapCellPosition.getRow();
        if (fromColumn == goColumn && fromRow == goRow) {
            return true;
        } else {
            return false;
        }
   }
   virtual Layer * createAllBinaryTiledLayerArray(BasicGeographicMap * geographicMapInterfaceArray)
   {
        Layer * tiledLayerArray;
        tiledLayerArray = ((Layer *) JR_newArray(sizeof(Layer), JR_len(geographicMapInterfaceArray)));
        return this.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0);
   }
   virtual Layer * getAllBinaryTiledLayerArray(BasicGeographicMap * geographicMapInterfaceArray, Layer * tiledLayerArray, int startIndex)
   {
      int jtemp1;
      int jtemp2;
        BasicGeographicMap geographicMapInterface;
        int size;
        int count;
        geographicMapInterface = null;
        size = JR_len(geographicMapInterfaceArray);
        count = 0;
        index--; jtemp2 = index;
        { int index; for (index = size + startIndex; jtemp2 >= startIndex; ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            jtemp1 = count; count++;
            tiledLayerArray[jtemp1] = geographicMapInterface.getAllBinaryTiledLayer();
        } }
        return tiledLayerArray;
   }
   virtual void move(BasicGeographicMap * geographicMapInterfaceArray, int dx, int dy)
   {
      int jtemp4;
        BasicGeographicMap geographicMapInterface;
        int size;
        geographicMapInterface = null;
        size = JR_len(geographicMapInterfaceArray);
        index--; jtemp4 = index;
        { int index; for (index = size; jtemp4 >= 0; ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            
            geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy);
        } }
   }
   virtual void setPosition(BasicGeographicMap * geographicMapInterfaceArray, int x, int y)
   {
      int jtemp7;
        BasicGeographicMap geographicMapInterface;
        int size;
        geographicMapInterface = null;
        size = JR_len(geographicMapInterfaceArray);
        index--; jtemp7 = index;
        { int index; for (index = size; jtemp7 >= 0; ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            
            
            geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP());
        } }
   }
};

BasicGeographicMapUtil BasicGeographicMapUtil_instance;

void BasicGeographicMapUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicGeographicMapUtil_instance = (BasicGeographicMapUtil { }).jinit_BasicGeographicMapUtil_0();
}

BasicGeographicMapUtil BasicGeographicMapUtil_getInstance()
{
        return (BasicGeographicMapUtil_jclinit(), BasicGeographicMapUtil_instance);
}


