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
import "BasicArrayList"
import "GeographicMapCellPosition"
import "AngleInfo"
import "NamedAngle"
import "GeographicMapCellHistory"

public class RTSLayerLogHelper : JObject
{
public:

   RTSLayerLogHelper jinit_RTSLayerLogHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setClosestGeographicMapCellHistory(JObject associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
   {
   }
   virtual void trackTo(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, JString reason)
   {
   }
   virtual void turnTo(JObject associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo angleInfo, int angle, NamedAngle movementAngle, bool evading, int targetAngle)
   {
   }
   virtual void doneMoving(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void closeEnough(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void movingLeft(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void movingRight(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void movingUp(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void movingDown(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void currentMoveEnded(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void evade(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void rotateLeft(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void rotateRight(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void handle(JObject associatedAdvancedRTSGameLayer, NamedAngle movementAngle)
   {
   }
   virtual void noRotation(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void notOnPath(JObject associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList)
   {
   }
};

RTSLayerLogHelper RTSLayerLogHelper_instance;

void RTSLayerLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSLayerLogHelper_instance = (RTSLayerLogHelper { }).jinit_RTSLayerLogHelper_0();
}

RTSLayerLogHelper RTSLayerLogHelper_getInstance()
{
        return (RTSLayerLogHelper_jclinit(), RTSLayerLogHelper_instance);
}


