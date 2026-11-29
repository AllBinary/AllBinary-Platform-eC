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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerPositionFinderInterface"
import "DropCellPositionHistory"
import "AllBinaryLayer"
import "WaypointCellPositionHistory"
import "GeographicMapCellPosition"

public class AdvancedRTSGameLayerPositionFinder : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LayerPositionFinderInterface") || JObject::jimplements(jname);
   }
   AdvancedRTSGameLayerPositionFinder jinit_AdvancedRTSGameLayerPositionFinder_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual AllBinaryLayer getLayerInterface(GeographicMapCellPosition geographicMapCellPosition)
   {
      DropCellPositionHistory jtemp1;
      WaypointCellPositionHistory jtemp2;
        AllBinaryLayer layerInterface;
        jtemp1 = DropCellPositionHistory_getInstance();
        layerInterface = jtemp1.getLayerInterface(geographicMapCellPosition);
        if (layerInterface == (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER)) {
            jtemp2 = WaypointCellPositionHistory_getInstance();
            layerInterface = jtemp2.getLayerInterface(geographicMapCellPosition);
        }
        return layerInterface;
   }
};

AdvancedRTSGameLayerPositionFinder AdvancedRTSGameLayerPositionFinder_instance;

void AdvancedRTSGameLayerPositionFinder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AdvancedRTSGameLayerPositionFinder_instance = (AdvancedRTSGameLayerPositionFinder { }).jinit_AdvancedRTSGameLayerPositionFinder_0();
}

AdvancedRTSGameLayerPositionFinder AdvancedRTSGameLayerPositionFinder_getInstance()
{
        return (AdvancedRTSGameLayerPositionFinder_jclinit(), AdvancedRTSGameLayerPositionFinder_instance);
}


