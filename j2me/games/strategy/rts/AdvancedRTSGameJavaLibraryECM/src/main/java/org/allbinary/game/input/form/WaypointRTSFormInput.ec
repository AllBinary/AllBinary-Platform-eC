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
import "RTSFormInput"
import "RTSLayerEvent"
import "NullRTSLayer"
import "GameNotificationEvent"
import "NullPathFindingLayer"
import "PathFindingLayerInterface"
import "SmallIntegerSingletonFactory"
import "BasicColorFactory"
import "RTSGameStrings"
import "BooleanFactory"
import "Group"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "CollidableDestroyableDamageableLayer"
import "GameNotificationEventHandler"
import "AllBinaryTiledLayer"
import "GeographicMapCellPosition"
import "RTSPlayerLayerInterface"
import "AllBinaryLayerManager"
import "GPoint"
import "RTSLayer"
import "Layer"
import "ABCustomItem"
import "GeographicMapCellPositionAreaBase"
import "BasicArrayList"
import "DropCellPositionHistory"
import "WaypointCellPositionHistory"
import "ErrorSound"
import "RaceTrackGeographicMapCellTypeFactory"
import "GeographicMapCellType"
import "Capital"
import "StringMaker"
import "WaypointLayer"
import "RTSPlayerGameInput"
import "AdvancedRTSPlayerLayerInterface"
import "AdvancedRTSGameLayer"
import "RTSLayerUtil"
import "PrimaryWaypointHelper"
import "WaypointEventHandlerFactory"

public class WaypointRTSFormInput : RTSFormInput
{
public:
   RTSLayerEvent WAYPOINT_EVENT;
   GameNotificationEvent dragToSpotGameNotificationEvent;
   GameNotificationEvent spotTakenGameNotificationEvent;
   GameNotificationEvent buildingCollisionGameNotificationEvent;
   GameNotificationEvent roadCollisionGameNotificationEvent;
   GameNotificationEvent newWaypointGameNotificationEvent;
   GameNotificationEvent noMoneyGameNotificationEvent;
   bool isPrimaryWaypointCreator;
   JObject stickyAssociatedRtsLayer;

   void jfields_WaypointRTSFormInput()
   {
    this.WAYPOINT_EVENT = (RTSLayerEvent { }).jinit_RTSLayerEvent_1((NullRTSLayer_jclinit(), NullRTSLayer_NULL_RTS_LAYER));
    this.stickyAssociatedRtsLayer = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
   }
   WaypointRTSFormInput jinit_WaypointRTSFormInput_2(Group * groupInterface, bool isPrimaryWaypointCreator)
   {
      RTSGameStrings jtemp1;
      BooleanFactory jtemp2;
      RTSGameStrings jtemp3;
      BooleanFactory jtemp4;
      RTSGameStrings jtemp5;
      BooleanFactory jtemp6;
      RTSGameStrings jtemp7;
      BooleanFactory jtemp8;
      RTSGameStrings jtemp9;
      BooleanFactory jtemp10;
      RTSGameStrings jtemp11;
      BooleanFactory jtemp12;
      {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        BasicColorFactory basicColorFactory;
        jinit_RTSFormInput_1((void *)(groupInterface));
        jfields_WaypointRTSFormInput();
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        basicColorFactory = BasicColorFactory_getInstance();
        jtemp1 = RTSGameStrings_getInstance();
        jtemp2 = BooleanFactory_getInstance();
        this.dragToSpotGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp1.DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp2.FALSE);
        jtemp3 = RTSGameStrings_getInstance();
        jtemp4 = BooleanFactory_getInstance();
        this.spotTakenGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp3.SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp4.FALSE);
        jtemp5 = RTSGameStrings_getInstance();
        jtemp6 = BooleanFactory_getInstance();
        this.buildingCollisionGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp5.BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp6.FALSE);
        jtemp7 = RTSGameStrings_getInstance();
        jtemp8 = BooleanFactory_getInstance();
        this.roadCollisionGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp7.ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp8.FALSE);
        jtemp9 = RTSGameStrings_getInstance();
        jtemp10 = BooleanFactory_getInstance();
        this.newWaypointGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp9.NEW_WAYPOINT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp10.FALSE);
        jtemp11 = RTSGameStrings_getInstance();
        jtemp12 = BooleanFactory_getInstance();
        this.noMoneyGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp11.NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, jtemp12.FALSE);
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.dragToSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newWaypointGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
   }
   virtual void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
   {
      GameNotificationEventHandler jtemp13;
      GameNotificationEventHandler jtemp14;
        RTSFormInput::process(layerManager);
        if (this.isStickyItemSelected() || associatedRtsLayer == CollidableDestroyableDamageableLayer_getNullInstance()) {
            if (this.isStickyItemSelected() && associatedRtsLayer == CollidableDestroyableDamageableLayer_getNullInstance()) {
                JObject geographicMapCompositeInterface;
                BasicGeographicMap geographicMapInterface;
                AllBinaryTiledLayer allBinaryTiledLayer;
                int x;
                int y;
                GeographicMapCellPosition geographicMapCellPosition;
                geographicMapCompositeInterface = ((JObject)(layerManager));
                geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
                allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                x = point.getX() + allBinaryTiledLayer.getXP();
                y = point.getY() + allBinaryTiledLayer.getYP();
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
                this.processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition);
            } else {
                if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                    jtemp14 = GameNotificationEventHandler_getInstance();
                    jtemp14.fireEvent(this.dragToSpotGameNotificationEvent);
                }
            }
        } else {
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp13 = GameNotificationEventHandler_getInstance();
                jtemp13.fireEvent(this.spotTakenGameNotificationEvent);
            }
        }
   }
   void processCellPosition(JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GeographicMapCellPosition geographicMapCellPosition)
   {
        int itemIndex;
        itemIndex = this.getSelectedStickyItemIndex();
        if (this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] == CollidableDestroyableDamageableLayer_getNullInstance()) {
            this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] = this.getInstance3(layerManager, this.getSelectedStickyItem(), geographicMapCellPosition);
        } else {
            GPoint cellPoint;
            RTSLayer rtsLayer;
            JObject geographicMapCompositeInterface;
            BasicGeographicMap geographicMapInterface;
            cellPoint = geographicMapCellPosition.getPoint();
            rtsLayer = ((RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)]));
            rtsLayer.setPosition(cellPoint.getX(), cellPoint.getY(), rtsLayer.getZP());
            geographicMapCompositeInterface = ((JObject)(rtsLayer.allBinaryGameLayerManagerP));
            geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
            rtsLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        this.attemptBuild(rtsPlayerLayerInterface, layerManager, ((RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)])), itemIndex);
   }
   virtual void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
   {
      ABHashtable jtemp15;
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Set Sticking Item: ")), JR_ofObject(item)), this, JR_lit("processSticky"));
        this.setSelectedStickyItem(item);
        this.setSelectedStickyItemIndex(index);
        this.setStickyItemSelected(true);
        this.stickyAssociatedRtsLayer = ((RTSLayer)(associatedRtsLayer));
        jtemp15 = this.getHashtable();
        jtemp15.put((Layer_jclinit(), Layer_ID), associatedRtsLayer);
   }
   virtual bool attemptBuild(JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int itemIndex)
   {
      DropCellPositionHistory jtemp16;
      WaypointCellPositionHistory jtemp17;
      GameNotificationEventHandler jtemp18;
      GameNotificationEventHandler jtemp19;
      GameNotificationEventHandler jtemp21;
      WaypointCellPositionHistory jtemp22;
      AdvancedPlayerOwnedRTSLayers jtemp23;
      WaypointBase jtemp24;
      WaypointBehaviorBase jtemp25;
      GameNotificationEventHandler jtemp26;
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea;
        BasicArrayList list;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
        GeographicMapCellType geographicMapCellType;
        int cost;
        Capital capital;
        StringMaker stringBuffer;
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Layer: ")), JR_ofObject(layerInterface)), this, JR_lit("attemptBuild"));
        if (layerInterface == null) {
            this.logUtil.put(JR_lit("Layer was null"), this, JR_lit("attemptBuild"), (Exception { }).jinit_Exception_0());
            return false;
        }
        geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        list = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        jtemp16 = DropCellPositionHistory_getInstance();
        jtemp17 = WaypointCellPositionHistory_getInstance();
        if (jtemp16.anyCellPositionWithDrop(list) || jtemp17.anyCellPositionWithDrop(list)) {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp18 = GameNotificationEventHandler_getInstance();
                jtemp18.fireEvent(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        geographicMapCompositeInterface = ((JObject)(layerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(geographicMapInterface.getGeographicMapCellTypeFactory()));
        geographicMapCellType = null;
        
        { int index; for (index = list.size(); --index >= 0; ) {
            geographicMapCellType = geographicMapInterface.getCellTypeAt(((GeographicMapCellPosition)(list.get_(index))));
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
                if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                    jtemp19 = GameNotificationEventHandler_getInstance();
                    jtemp19.fireEvent(this.roadCollisionGameNotificationEvent);
                }
                return false;
            }
        } }
        cost = layerInterface.getCost();
        capital = ((Capital)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getCapital"))(rtsPlayerLayerInterface));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Trying to Build: "));
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(JR_lit(" for: $"));
        stringBuffer.appendint(cost);
        stringBuffer.append(JR_lit(" with "));
        stringBuffer.appendint(capital.getTotalMoney());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("attemptBuild"));
        if (cost <= capital.getTotalMoney()) {
            GeographicMapCellPosition geographicMapCellPosition;
            WaypointLayer waypointLayer;
            RTSPlayerGameInput rtsPlayerGameInput;
            JObject advancedRTSPlayerLayerInterface;
            AdvancedRTSGameLayer waypointAvancedRTSGameLayer;
            layerInterface.construct(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] = CollidableDestroyableDamageableLayer_getNullInstance();
            capital.removeMoney(cost);
            jtemp22 = WaypointCellPositionHistory_getInstance();
            jtemp22.addList(list, layerInterface);
            geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layerInterface.getXP(), layerInterface.getYP());
            waypointLayer = ((WaypointLayer)(layerInterface));
            this.addWayPoint(waypointLayer);
            rtsPlayerGameInput = ((RTSPlayerGameInput)(((PlayerGameInput)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getPlayerGameInput"))(rtsPlayerLayerInterface))));
            rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, geographicMapCellPosition);
            advancedRTSPlayerLayerInterface = ((JObject)(rtsPlayerLayerInterface));
            jtemp23 = ((AdvancedPlayerOwnedRTSLayers)((void * (*)(void *))JR_method(advancedRTSPlayerLayerInterface, "getAdvancedPlayerOwnedRTSLayers"))(advancedRTSPlayerLayerInterface));
            jtemp23.addWaypoint(layerInterface);
            layerManager.append(layerInterface);
            waypointAvancedRTSGameLayer = ((AdvancedRTSGameLayer)(waypointLayer));
            jtemp25 = waypointAvancedRTSGameLayer.getWaypointBehavior();
            jtemp24 = jtemp25.getWaypoint();
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, jtemp24.getSound());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp26 = GameNotificationEventHandler_getInstance();
                jtemp26.fireEvent(this.newWaypointGameNotificationEvent);
            }
            return true;
        } else {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp21 = GameNotificationEventHandler_getInstance();
                jtemp21.fireEvent(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
   }
   void addWayPoint(WaypointLayer layerInterface)
   {
      WaypointBehaviorBase jtemp27;
      RTSLayerUtil jtemp28;
      PrimaryWaypointHelper jtemp29;
      WaypointEventHandler jtemp30;
        AdvancedRTSGameLayer stickyAssociatedAdvandedRtsLayer;
        BasicArrayList list;
        stickyAssociatedAdvandedRtsLayer = ((AdvancedRTSGameLayer)(this.stickyAssociatedRtsLayer));
        jtemp27 = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior();
        list = jtemp27.getOwnedWaypointList();
        jtemp28 = RTSLayerUtil_getInstance();
        jtemp28.destroyAndClear(list);
        list.add(layerInterface);
        if (this.isPrimaryWaypointCreator) {
            jtemp29 = PrimaryWaypointHelper_getInstance();
            jtemp29.setWaypointLayer(layerInterface);
        }
        this.WAYPOINT_EVENT.setRtsLayer(layerInterface);
        jtemp30 = WaypointEventHandlerFactory_getInstance1(layerInterface.getGroupInterface()[0]);
        jtemp30.fireEvent(this.WAYPOINT_EVENT);
   }
};


void WaypointRTSFormInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


