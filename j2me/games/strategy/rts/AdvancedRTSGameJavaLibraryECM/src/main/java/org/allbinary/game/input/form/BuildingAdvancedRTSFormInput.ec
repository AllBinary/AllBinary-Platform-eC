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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BuildingRTSFormInput"
import "GameNotificationEvent"
import "BasicColorFactory"
import "SmallIntegerSingletonFactory"
import "BooleanFactory"
import "Group"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "DropCellPositionHistory"
import "WaypointCellPositionHistory"
import "AdvancedRTSPlayerLayerInterface"
import "AdvancedPlayerOwnedRTSLayers"
import "ErrorSound"
import "GameNotificationEventHandler"
import "RTSPlayerLayerInterface"
import "RTSLayer"
import "RTSLayerEvent"
import "NullPathFindingLayer"
import "BuildingEventHandler"
import "LocalPlayerBuildingEventHandler"
import "AllBinaryLayerManager"

public class BuildingAdvancedRTSFormInput : BuildingRTSFormInput
{
public:
   GameNotificationEvent atLeastOneHouseGameNotificationEvent;
   RTSLayerEvent BUILD_BUILDING_RTS_LAYER_EVENT;

   void jfields_BuildingAdvancedRTSFormInput()
   {
    this.BUILD_BUILDING_RTS_LAYER_EVENT = (RTSLayerEvent { }).jinit_RTSLayerEvent_1((NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER));
   }
   BuildingAdvancedRTSFormInput jinit_BuildingAdvancedRTSFormInput_2(Group * groupInterface, bool isUnitProducer)
   {
      SmallIntegerSingletonFactory jtemp1;
      BooleanFactory jtemp2;
      {
        BasicColorFactory basicColorFactory;
        jinit_BuildingRTSFormInput_2((void *)(groupInterface), isUnitProducer);
        jfields_BuildingAdvancedRTSFormInput();
        basicColorFactory = BasicColorFactory_getInstance();
        jtemp1 = SmallIntegerSingletonFactory_getInstance();
        jtemp2 = BooleanFactory_getInstance();
        this.atLeastOneHouseGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, JR_lit("Build At Least One House First"), jtemp1.getAt(2), basicColorFactory.WHITE, jtemp2.FALSE);
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        BuildingRTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
   }
   virtual bool isPositionBlocked()
   {
      DropCellPositionHistory jtemp3;
      WaypointCellPositionHistory jtemp4;
        jtemp3 = DropCellPositionHistory_getInstance();
        jtemp4 = WaypointCellPositionHistory_getInstance();
        if (jtemp3.isCellPositionWithDrop(this.getSelectedGeographicCellPosition()) || jtemp4.isCellPositionWithDrop(this.getSelectedGeographicCellPosition())) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isBuildAttemptValid(JObject rtsPlayerLayerInterface, RTSLayer layerInterface)
   {
      BasicArrayList jtemp5;
      JString jtemp6;
      GameNotificationEventHandler jtemp7;
        JObject advancedRTSPlayerLayerInterface;
        AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers;
        int totalHouses;
        advancedRTSPlayerLayerInterface = ((JObject)(rtsPlayerLayerInterface));
        advancedPlayerOwnedRTSLayers = ((AdvancedPlayerOwnedRTSLayers)((void * (*)(void *))JR_method(advancedRTSPlayerLayerInterface, "getAdvancedPlayerOwnedRTSLayers"))(advancedRTSPlayerLayerInterface));
        jtemp5 = advancedPlayerOwnedRTSLayers.getHouseList();
        totalHouses = jtemp5.size();
        jtemp6 = layerInterface.getName();
        if (totalHouses < 1 && jtemp6.indexOf_1(JR_lit(" House")) < 0) {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp7 = GameNotificationEventHandler_getInstance();
                jtemp7.fireEvent(this.atLeastOneHouseGameNotificationEvent);
            }
            return false;
        }
        return BuildingRTSFormInput::isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface);
   }
   virtual void add(JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface)
   {
      BuildingEventHandler jtemp8;
      LocalPlayerBuildingEventHandler jtemp9;
        this.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer(layerInterface);
        jtemp8 = BuildingEventHandler_getInstance();
        jtemp8.fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        if (((bool (*)(void *))JR_method((((JObject)(rtsPlayerLayerInterface))), "isLocalPlayer"))((((JObject)(rtsPlayerLayerInterface))))) {
            jtemp9 = LocalPlayerBuildingEventHandler_getInstance();
            jtemp9.fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        }
        BuildingRTSFormInput::add(rtsPlayerLayerInterface, layerManager, layerInterface);
   }
};


void BuildingAdvancedRTSFormInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


