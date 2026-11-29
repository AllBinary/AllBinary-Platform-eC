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
// package org.allbinary.game.input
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

public class RTSGameLayerPositionFinder : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LayerPositionFinderInterface") || JObject::jimplements(jname);
   }
   RTSGameLayerPositionFinder jinit_RTSGameLayerPositionFinder_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual AllBinaryLayer getLayerInterface(GeographicMapCellPosition geographicMapCellPosition)
   {
      DropCellPositionHistory jtemp1;
        jtemp1 = DropCellPositionHistory_getInstance();
        return jtemp1.getLayerInterface(geographicMapCellPosition);
   }
};

RTSGameLayerPositionFinder RTSGameLayerPositionFinder_instance;

void RTSGameLayerPositionFinder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSGameLayerPositionFinder_instance = (RTSGameLayerPositionFinder { }).jinit_RTSGameLayerPositionFinder_0();
}

RTSGameLayerPositionFinder RTSGameLayerPositionFinder_getInstance()
{
        return (RTSGameLayerPositionFinder_jclinit(), RTSGameLayerPositionFinder_instance);
}


