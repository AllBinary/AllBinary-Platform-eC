/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "PathFindingLayerInterface"

public class RTSLayer2LogHelper : JObject
{
public:

   RTSLayer2LogHelper jinit_RTSLayer2LogHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void steeringUp(JObject pathFindingLayerInterface)
   {
   }
   virtual void steeringFireOrStop(JObject pathFindingLayerInterface)
   {
   }
   virtual void buildingAbove(JObject pathFindingLayerInterface)
   {
   }
   virtual void buildingChaseLeft(JObject pathFindingLayerInterface, int angle)
   {
   }
   virtual void buildingChaseRight(JObject pathFindingLayerInterface, int angle)
   {
   }
   virtual void buildingDown(JObject pathFindingLayerInterface)
   {
   }
   virtual void buildingChaseDown(JObject pathFindingLayerInterface, int angle)
   {
   }
   virtual void buildingChaseUp(JObject pathFindingLayerInterface, int angle)
   {
   }
   virtual void buildingLeft()
   {
   }
   virtual void buildingRight()
   {
   }
};

RTSLayer2LogHelper RTSLayer2LogHelper_instance;

void RTSLayer2LogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSLayer2LogHelper_instance = (RTSLayer2LogHelper { }).jinit_RTSLayer2LogHelper_0();
}

RTSLayer2LogHelper RTSLayer2LogHelper_getInstance()
{
        return (RTSLayer2LogHelper_jclinit(), RTSLayer2LogHelper_instance);
}


