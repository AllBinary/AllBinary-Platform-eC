/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "NullPathFindingLayer"
import "RTSPlayerLayerInterface"
import "AllBinaryLayerManager"
import "GameNotificationHud"
import "ScrollSelectionForm"
import "PlayerGameInput"
import "AllBinaryEventObject"
import "DestroyedEvent"
import "Capital"
import "NullRTSFormInputFactory"
import "RTSFormInput"
import "Sound"
import "PlayerOwnedRTSLayers"

public class NullRTSLayer : NullPathFindingLayer
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RTSPlayerLayerInterface") || !strcmp(jname, "GameNotificationHudCompositeInterface") || !strcmp(jname, "BuildMenuCompositeInterface") || !strcmp(jname, "PlayerGameInputCompositeInterface") || !strcmp(jname, "DestroyedEventListenerInterface") || !strcmp(jname, "TickableInterface") || !strcmp(jname, "PathFindingLayerInterface") || !strcmp(jname, "GameInputInterface") || !strcmp(jname, "EventListenerInterface") || !strcmp(jname, "NamedInterface") || !strcmp(jname, "WaypointLayerInterface") || !strcmp(jname, "GameKeyEventSourceInterface") || !strcmp(jname, "GroupInterfaceCompositeInterface") || !strcmp(jname, "DestroyableInterface") || NullPathFindingLayer::jimplements(jname);
   }

   NullRTSLayer jinit_NullRTSLayer_0()
   {
      jinit_NullPathFindingLayer_0();
      return this;
   }
   virtual JString getName()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void processInput(AllBinaryLayerManager layerManager)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void initInputProcessors()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GameNotificationHud getGameNotificationHud()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual ScrollSelectionForm getCurrentScrollSelectionForm()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setCurrentScrollSelectionForm(ScrollSelectionForm currentScrollSelectionForm)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual ScrollSelectionForm getBuildingScrollSelectionForm()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual PlayerGameInput getPlayerGameInput()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void onDestroyed(DestroyedEvent destroyedEvent)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Capital getCapital()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual RTSFormInput getRTSFormInput()
   {
        return NullRTSFormInputFactory_getInstance();
   }
   virtual void add(Sound sound)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual PlayerOwnedRTSLayers getPlayerOwnedRTSLayers()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool implmentsArtificialIntelligenceCompositeInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

NullRTSLayer NullRTSLayer_NULL_RTS_LAYER;

void NullRTSLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRTSLayer_NULL_RTS_LAYER = (NullRTSLayer { }).jinit_NullRTSLayer_0();
}


