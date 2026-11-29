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
import "GeographicMapCellPosition"

public class NullRTSGameLayerPositionFinder : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LayerPositionFinderInterface") || JObject::jimplements(jname);
   }
   NullRTSGameLayerPositionFinder jinit_NullRTSGameLayerPositionFinder_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual AllBinaryLayer getLayerInterface(GeographicMapCellPosition geographicMapCellPosition)
   {
      DropCellPositionHistory jtemp1;
        AllBinaryLayer layerInterface;
        jtemp1 = DropCellPositionHistory_getInstance();
        layerInterface = jtemp1.getLayerInterface(geographicMapCellPosition);
        return layerInterface;
   }
};

NullRTSGameLayerPositionFinder NullRTSGameLayerPositionFinder_instance;

void NullRTSGameLayerPositionFinder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRTSGameLayerPositionFinder_instance = (NullRTSGameLayerPositionFinder { }).jinit_NullRTSGameLayerPositionFinder_0();
}

NullRTSGameLayerPositionFinder NullRTSGameLayerPositionFinder_getInstance()
{
        return (NullRTSGameLayerPositionFinder_jclinit(), NullRTSGameLayerPositionFinder_instance);
}


