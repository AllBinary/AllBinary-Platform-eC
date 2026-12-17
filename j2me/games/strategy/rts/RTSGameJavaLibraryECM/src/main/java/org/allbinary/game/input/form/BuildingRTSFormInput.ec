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
import "RTSFormInput"
import "GameNotificationEvent"
import "DropCellPositionHistory"
import "SmallIntegerSingletonFactory"
import "BasicColorFactory"
import "RTSGameStrings"
import "BooleanFactory"
import "Group"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryGameLayerManager"
import "CollidableDestroyableDamageableLayer"
import "RTSPlayerLayerInterface"
import "AllBinaryLayerManager"
import "ABCustomItem"
import "LayerInterfaceFactoryImageItem"
import "DemoLockedWithCostLayerInterfaceFactoryInterface"
import "LockedUtil"
import "CommonStrings"
import "ErrorSound"
import "LockedFeatureNotificationUtil"
import "GeographicMapCellPosition"
import "SimpleGeographicMapCellPositionFactory"
import "GameNotificationEventHandler"
import "GeographicMapCellType"
import "RaceTrackGeographicMapCellTypeFactory"
import "RTSLayer"
import "GPoint"
import "StringMaker"
import "StringUtil"
import "GeographicMapCellPositionAreaBase"
import "BasicArrayList"
import "Capital"
import "RTSPlayerGameInput"
import "BuildingSound"

public class BuildingRTSFormInput : RTSFormInput
{
public:
   bool isUnitProducer;
   GameNotificationEvent buildOnPathGameNotificationEvent;
   GameNotificationEvent spotTakenGameNotificationEvent;
   GameNotificationEvent selectBuildSpotGameNotificationEvent;
   GameNotificationEvent roadCollisionGameNotificationEvent;
   GameNotificationEvent noMoneyGameNotificationEvent;
   GameNotificationEvent buildingCollisionGameNotificationEvent;
   GameNotificationEvent structureToCloseCollisionGameNotificationEvent;
   GameNotificationEvent buildingGameNotificationEvent;
   GameNotificationEvent mapEdgeGameNotificationEvent;
   DropCellPositionHistory dropCellPositionHistory;

   void jfields_BuildingRTSFormInput()
   {
    this.dropCellPositionHistory = DropCellPositionHistory_getInstance();
   }
   BuildingRTSFormInput jinit_BuildingRTSFormInput_2(Group * groupInterface, bool isUnitProducer)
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
      RTSGameStrings jtemp13;
      BooleanFactory jtemp14;
      RTSGameStrings jtemp15;
      BooleanFactory jtemp16;
      RTSGameStrings jtemp17;
      BooleanFactory jtemp18;
      {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        BasicColorFactory basicColorFactory;
        jinit_RTSFormInput_1((void *)(groupInterface));
        jfields_BuildingRTSFormInput();
        this.isUnitProducer = isUnitProducer;
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        basicColorFactory = BasicColorFactory_getInstance();
        jtemp1 = RTSGameStrings_getInstance();
        jtemp2 = BooleanFactory_getInstance();
        this.buildOnPathGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp1.BUILD_ON_PATH, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp2.FALSE);
        jtemp3 = RTSGameStrings_getInstance();
        jtemp4 = BooleanFactory_getInstance();
        this.spotTakenGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp3.SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp4.FALSE);
        jtemp5 = RTSGameStrings_getInstance();
        jtemp6 = BooleanFactory_getInstance();
        this.selectBuildSpotGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp5.SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp6.FALSE);
        jtemp7 = RTSGameStrings_getInstance();
        jtemp8 = BooleanFactory_getInstance();
        this.roadCollisionGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp7.ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp8.FALSE);
        jtemp9 = RTSGameStrings_getInstance();
        jtemp10 = BooleanFactory_getInstance();
        this.noMoneyGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp9.NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp10.FALSE);
        jtemp11 = RTSGameStrings_getInstance();
        jtemp12 = BooleanFactory_getInstance();
        this.buildingCollisionGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp11.BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp12.FALSE);
        jtemp13 = RTSGameStrings_getInstance();
        jtemp14 = BooleanFactory_getInstance();
        this.structureToCloseCollisionGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp13.STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp14.FALSE);
        jtemp15 = RTSGameStrings_getInstance();
        jtemp16 = BooleanFactory_getInstance();
        this.buildingGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp15.BUILDING, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp16.FALSE);
        jtemp17 = RTSGameStrings_getInstance();
        jtemp18 = BooleanFactory_getInstance();
        this.mapEdgeGameNotificationEvent = (GameNotificationEvent { }).jinit_GameNotificationEvent_5(this, jtemp17.MAP_EDGE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, jtemp18.FALSE);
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
        this.buildOnPathGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.selectBuildSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.structureToCloseCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.mapEdgeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
   }
   virtual void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int itemIndex)
   {
        RTSFormInput::process(layerManager);
        this.buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex);
   }
   virtual bool isPositionBlocked()
   {
        return this.dropCellPositionHistory.isCellPositionWithDrop(this.getSelectedGeographicCellPosition());
   }
   bool isDemoLocked(ABCustomItem item)
   {
      LockedUtil jtemp19;
        LayerInterfaceFactoryImageItem factoryItem;
        JObject layerInterfaceFactoryInterface;
        factoryItem = ((LayerInterfaceFactoryImageItem)(item));
        layerInterfaceFactoryInterface = ((JObject)(factoryItem.getLayerInterfaceFactoryInterface()));
        jtemp19 = LockedUtil_getInstance();
        if (jtemp19.isLocked() && ((bool (*)(void *))JR_method(layerInterfaceFactoryInterface, "isDemoLocked"))(layerInterfaceFactoryInterface)) {
            return true;
        } else {
            return false;
        }
   }
   virtual void buildFromMotionInput(JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int itemIndex)
   {
      LockedFeatureNotificationUtil jtemp20;
      GameNotificationEventHandler jtemp21;
      GameNotificationEventHandler jtemp22;
      GameNotificationEventHandler jtemp23;
        CommonStrings commonStrings;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        GeographicMapCellPosition geographicMapCellPosition;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(commonStrings.START, this, JR_lit("buildFromMotionInput"));
        if (layerManager == null) {
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
        }
        geographicMapCompositeInterface = ((JObject)(layerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        if (this.isDemoLocked(item)) {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            jtemp20 = LockedFeatureNotificationUtil_getInstance();
            jtemp20.fireWithColor(geographicMapInterface.getForegroundBasicColor());
            return;
        }
        geographicMapCellPosition = this.getSelectedGeographicCellPosition();
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            if (!this.isPositionBlocked()) {
                GeographicMapCellType geographicMapCellType;
                RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
                geographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
                raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(geographicMapInterface.getGeographicMapCellTypeFactory()));
                if (!raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    RTSLayer rtsLayer;
                    if (this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] == CollidableDestroyableDamageableLayer_getNullInstance()) {
                        this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] = this.getInstance3(layerManager, item, geographicMapCellPosition);
                    } else {
                        RTSLayer positionedLayer;
                        GPoint cellPoint;
                        positionedLayer = ((RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)]));
                        cellPoint = geographicMapCellPosition.getPoint();
                        positionedLayer.setPosition(cellPoint.getX(), cellPoint.getY(), cellPoint.getZ());
                        positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
                    }
                    rtsLayer = ((RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)]));
                    this.attemptBuild(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex);
                } else {
                    ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
                    if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                        jtemp23 = GameNotificationEventHandler_getInstance();
                        jtemp23.fireEvent(this.buildOnPathGameNotificationEvent);
                    }
                }
            } else {
                ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
                if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                    jtemp22 = GameNotificationEventHandler_getInstance();
                    jtemp22.fireEvent(this.spotTakenGameNotificationEvent);
                }
            }
        } else {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp21 = GameNotificationEventHandler_getInstance();
                jtemp21.fireEvent(this.selectBuildSpotGameNotificationEvent);
            }
        }
   }
   virtual bool attemptBuild(JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int itemIndex)
   {
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringUtil jtemp27;
      GameNotificationEventHandler jtemp28;
      GameNotificationEventHandler jtemp29;
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea;
        BasicArrayList occupyList;
        GeographicMapCellType geographicMapCellType;
        int cost;
        Capital capital;
        StringMaker stringBuffer;
        jtemp27 = StringUtil_getInstance();
        jtemp26 = (StringMaker { }).jinit_StringMaker_0();
        jtemp25 = jtemp26.append(JR_lit("Layer: "));
        jtemp24 = jtemp25.append(jtemp27.toString1(layerInterface));
        this.logUtil.putF(jtemp24.toString(), this, JR_lit("attemptBuild"));
        geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (!this.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface)) {
            return false;
        }
        geographicMapCellType = null;
        { int index; for (index = occupyList.size() - 1; index >= 0; index--) {
            JObject geographicMapCompositeInterface;
            BasicGeographicMap geographicMapInterface;
            RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
            geographicMapCompositeInterface = ((JObject)(layerManager));
            geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
            geographicMapCellType = geographicMapInterface.getCellTypeAt(((GeographicMapCellPosition)(occupyList.get_(index))));
            raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(geographicMapInterface.getGeographicMapCellTypeFactory()));
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
                if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                    jtemp28 = GameNotificationEventHandler_getInstance();
                    jtemp28.fireEvent(this.roadCollisionGameNotificationEvent);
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
            layerInterface.construct(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[JR_index((void *)(this.newUnconstructedRTSLayerInterfaceArray), itemIndex)] = CollidableDestroyableDamageableLayer_getNullInstance();
            capital.removeMoney(cost);
            this.add(rtsPlayerLayerInterface, layerManager, layerInterface);
            return true;
        } else {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp29 = GameNotificationEventHandler_getInstance();
                jtemp29.fireEvent(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
   }
   virtual bool isBuildAttemptValid(JObject rtsPlayerLayerInterface, RTSLayer layerInterface)
   {
      GameNotificationEventHandler jtemp30;
      GameNotificationEventHandler jtemp31;
      GameNotificationEventHandler jtemp32;
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea;
        BasicArrayList occupyList;
        geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (this.dropCellPositionHistory.anyCellPositionWithDrop(occupyList)) {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp30 = GameNotificationEventHandler_getInstance();
                jtemp30.fireEvent(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        if (this.isUnitProducer && this.dropCellPositionHistory.anyCellPositionWithDrop(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList())) {
            ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
            if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                jtemp32 = GameNotificationEventHandler_getInstance();
                jtemp32.fireEvent(this.structureToCloseCollisionGameNotificationEvent);
            }
            return false;
        } else {
            if (this.isSurroundingCellsOffMap(layerInterface)) {
                ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, ErrorSound_getInstance());
                if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
                    jtemp31 = GameNotificationEventHandler_getInstance();
                    jtemp31.fireEvent(this.mapEdgeGameNotificationEvent);
                }
                return false;
            }
        }
        return true;
   }
   virtual void add(JObject rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface)
   {
      GameNotificationEventHandler jtemp33;
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea;
        BasicArrayList occupyList;
        RTSPlayerGameInput rtsPlayerGameInput;
        geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        this.dropCellPositionHistory.addAll(occupyList, layerInterface);
        rtsPlayerGameInput = ((RTSPlayerGameInput)(((PlayerGameInput)((void * (*)(void *))JR_method(rtsPlayerLayerInterface, "getPlayerGameInput"))(rtsPlayerLayerInterface))));
        rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, this.getSelectedGeographicCellPosition());
        layerManager.append(layerInterface);
        ((void (*)(void *, void *))JR_method(rtsPlayerLayerInterface, "add"))(rtsPlayerLayerInterface, BuildingSound_getInstance());
        if (!((bool (*)(void *))JR_method(rtsPlayerLayerInterface, "implmentsArtificialIntelligenceCompositeInterface"))(rtsPlayerLayerInterface)) {
            jtemp33 = GameNotificationEventHandler_getInstance();
            jtemp33.fireEvent(this.buildingGameNotificationEvent);
        }
   }
   bool isSurroundingCellsOffMap(RTSLayer layerInterface)
   {
      StringUtil jtemp34;
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea;
        BasicArrayList occupyList;
        BasicArrayList surroundList;
        int occupySize;
        int surroundSize;
        StringMaker stringBuffer;
        bool isSurroundOffMap;
        geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        occupySize = occupyList.size();
        surroundSize = surroundList.size();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("occupySize: "));
        stringBuffer.appendint(occupySize);
        stringBuffer.append(JR_lit(" surroundSize: "));
        stringBuffer.appendint(surroundSize);
        stringBuffer.append(JR_lit(" surroundList: "));
        jtemp34 = StringUtil_getInstance();
        stringBuffer.append(jtemp34.toString1(surroundList));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("isSurroundingCellsOffMap"));
        isSurroundOffMap = false;
        if (occupySize == 1 && surroundSize != 8) {
            isSurroundOffMap = 1;
        } else if (occupySize == 4 && surroundSize != 12) {
            isSurroundOffMap = 1;
        }
        if (occupySize == 0 || isSurroundOffMap) {
            return true;
        } else {
            return false;
        }
   }
};


void BuildingRTSFormInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


