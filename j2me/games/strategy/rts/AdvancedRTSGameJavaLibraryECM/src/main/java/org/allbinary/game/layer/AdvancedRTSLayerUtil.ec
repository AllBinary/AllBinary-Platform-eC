/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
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
import "RTSLayerUtil"
import "ABHashtable"
import "WorkWaypoint"
import "SmallIntegerSingletonFactory"
import "BaseRaceTrackGeographicMap"

public class AdvancedRTSLayerUtil : JObject
{
public:

   AdvancedRTSLayerUtil jinit_AdvancedRTSLayerUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual ABHashtable createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap baseRaceTrackGeographicMap)
   {
      RTSLayerUtil jtemp1;
      SmallIntegerSingletonFactory jtemp2;
        ABHashtable hashtable;
        jtemp1 = RTSLayerUtil_getInstance();
        hashtable = jtemp1.createFakeRTSLayerHashtable(baseRaceTrackGeographicMap);
        jtemp2 = SmallIntegerSingletonFactory_getInstance();
        hashtable.put_2_ObjectObject((WorkWaypoint_jclinit(), WorkWaypoint_ID), jtemp2.getAt(50));
        return hashtable;
   }
};

AdvancedRTSLayerUtil AdvancedRTSLayerUtil_instance;

void AdvancedRTSLayerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AdvancedRTSLayerUtil_instance = (AdvancedRTSLayerUtil { }).jinit_AdvancedRTSLayerUtil_0();
}

AdvancedRTSLayerUtil AdvancedRTSLayerUtil_getInstance()
{
        return (AdvancedRTSLayerUtil_jclinit(), AdvancedRTSLayerUtil_instance);
}


