/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellPositionAreaBase"
import "CellPositionsUtil"
import "LayerCoveringCellPositionsUtil"
import "BasicArrayListS"
import "BasicArrayList"
import "CircularIndexUtil"
import "AllBinaryLayer"
import "BasicArrayListUtil"
import "BasicGeographicMap"
import "GeographicMapCellPosition"

public class GeographicMapCellPositionArea : GeographicMapCellPositionAreaBase
{
public:
   CellPositionsUtil cellPositionsUtil;
   LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
   BasicArrayList reusableOccupyingGeographicMapCellPositionList;
   BasicArrayList reusableSurroundingGeographicMapCellPositionList;
   CircularIndexUtil surroundingCircularIndexUtil;
   AllBinaryLayer layerInterface;
   BasicArrayList LIST;
   BasicArrayList occupyingGeographicMapCellPositionList;
   BasicArrayList surroundingGeographicMapCellPositionList;

   void jfields_GeographicMapCellPositionArea()
   {
      BasicArrayListUtil jtemp1;
    this.cellPositionsUtil = CellPositionsUtil_getInstance();
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil_getInstance();
    this.reusableOccupyingGeographicMapCellPositionList = (BasicArrayListS { }).jinit_BasicArrayListS_1(4);
    this.reusableSurroundingGeographicMapCellPositionList = (BasicArrayListS { }).jinit_BasicArrayListS_1(12);
    this.surroundingCircularIndexUtil = CircularIndexUtil_createInstance(0);
    jtemp1 = BasicArrayListUtil_getInstance();
    this.LIST = jtemp1.getImmutableInstance();
    this.occupyingGeographicMapCellPositionList = this.LIST;
    this.surroundingGeographicMapCellPositionList = this.LIST;
   }
   GeographicMapCellPositionArea jinit_GeographicMapCellPositionArea_1(AllBinaryLayer layerInterface)
   {
      jinit_GeographicMapCellPositionAreaBase_0();
      jfields_GeographicMapCellPositionArea();
      {
        this.layerInterface = layerInterface;
      }
      return this;
   }
   virtual void update(BasicGeographicMap geographicMapInterface)
   {
        this.occupyingGeographicMapCellPositionList = this.layerCoveringCellPositionsUtil.getAllXY(geographicMapInterface, this.layerInterface, this.layerInterface.getXP(), this.layerInterface.getYP(), this.reusableOccupyingGeographicMapCellPositionList);
        this.surroundingGeographicMapCellPositionList = this.cellPositionsUtil.getAllSurrounding(geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList);
        this.surroundingCircularIndexUtil.setSize(this.surroundingGeographicMapCellPositionList.size());
   }
   virtual BasicArrayList getOccupyingGeographicMapCellPositionList()
   {
        return this.occupyingGeographicMapCellPositionList;
   }
   virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
   {
        return this.surroundingGeographicMapCellPositionList;
   }
   virtual GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition()
   {
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = ((GeographicMapCellPosition)(this.surroundingGeographicMapCellPositionList.get_(this.surroundingCircularIndexUtil.getIndex())));
        this.surroundingCircularIndexUtil.next();
        return geographicMapCellPosition;
   }
};


void GeographicMapCellPositionArea_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


