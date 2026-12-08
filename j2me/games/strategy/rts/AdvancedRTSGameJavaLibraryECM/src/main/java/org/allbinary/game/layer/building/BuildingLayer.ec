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
// package org.allbinary.game.layer.building
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvancedRTSGameLayer"
import "RotationAnimationInterfaceCompositeInterface"
import "TrackingEventListenerInterface"
import "NullAnimationFactory"
import "AnimationInterfaceFactoryInterface"
import "NullIndexedAnimationFactory"
import "RemoteInfo"
import "SimulatedBuildingPropertiesFactory"
import "AdvancedRTSProperties"
import "GroupFactory"
import "StringUtil"
import "Health"
import "NullRTSFormInputFactory"
import "RectangleFactory"
import "TrackingEvent"
import "DamageFloaters"
import "Paintable"
import "ABHashtable"
import "NullPathFindingLayer"
import "TileLayerPositionIntoViewPosition"
import "CollidableRTSBehavior"
import "Waypoint"
import "SelectSound"
import "BuildingPropertiesFactory"
import "Group"
import "RTSFormInput"
import "ProceduralAnimationInterfaceFactoryInterface"
import "Rectangle"
import "AdvancedRTSPlayerLayerInterface"
import "RTSPlayerLayerInterface"
import "TrackingEventHandler"
import "TimeDelayHelper"
import "SecondaryPlayerQueueFactory"
import "ExplosionBasicSound"
import "AllBinaryLayerManager"
import "RTSLayerUtil"
import "BasicArrayList"
import "DirectionFactory"
import "Direction"
import "GeographicMapDirectionUtil"
import "GeographicMapCellPosition"
import "BasicArrayListD"
import "BasicArrayListS"
import "Graphics"
import "GeographicMapCellPositionAreaBase"
import "VisibleCellPositionsSingleton"
import "DropCellPositionHistory"
import "BuildingInfoHudPaintable"
import "SelectionHudPaintable"
import "RotationAnimation"

public class BuildingLayer : AdvancedRTSGameLayer
{
public:
   int buildingLevelCost;
   int productivity;
   int efficiency;
   int efficiencyPerLevel;
   TrackingEvent trackingEvent;
   DamageFloaters damageFloaters;
   Paintable damageFloatersPaintableInterface;
   Paintable healthBar;
   ABHashtable pathsHashtable;
   bool local;
   TimeDelayHelper timeDelayHelper;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RotationAnimationInterfaceCompositeInterface") || !strcmp(jname, "TrackingEventListenerInterface") || !strcmp(jname, "IndexedAnimationInterfaceCompositeInterface") || !strcmp(jname, "EventListenerInterface") || AdvancedRTSGameLayer::jimplements(jname);
   }

   void jfields_BuildingLayer()
   {
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(3000);
   }
   BuildingLayer jinit_BuildingLayer_17(RemoteInfo remoteInfo, BuildingPropertiesFactory buildingPropertiesFactory, AdvancedRTSProperties advancedRTSProperties, Group * groupInterface, JString rootName, JString name, Health healthInterface, RTSFormInput rtsFormInput, JObject animationInterfaceFactoryInterface, JObject emptyAnimationInterfaceFactoryInterface, JObject baseAnimationInterfaceFactoryInterface, JObject buildAnimationInterfaceFactoryInterface, JObject verticleBuildAnimationInterfaceFactoryInterface, JObject proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y)
   {
      WaypointBehaviorBase jtemp4;
      {
        jinit_AdvancedRTSGameLayer_18(remoteInfo, (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER), advancedRTSProperties, (void *)(groupInterface), rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, (TileLayerPositionIntoViewPosition { }).jinit_TileLayerPositionIntoViewPosition_0());
        jfields_BuildingLayer();
        this.setCollidableInferface((CollidableRTSBehavior { }).jinit_CollidableRTSBehavior_1(true));
        jtemp4 = this.getWaypointBehavior();
        jtemp4.setWaypoint((Waypoint { }).jinit_Waypoint_2(this, SelectSound_getInstance()));
        this.damageFloaters = buildingPropertiesFactory.getDamageFloaters(this);
        this.damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface;
        this.healthBar = buildingPropertiesFactory.getHealthBar(this);
        this.pathsHashtable = buildingPropertiesFactory.getHashtable();
        this.setMaxLevel(30);
        this.setProductivity(1);
        this.setEfficiency(this.calculateEfficiency());
        this.efficiencyPerLevel = buildingPropertiesFactory.getEfficiencyPerLevel(this);
        this.efficiency = this.efficiencyPerLevel;
        this.generateMoveOutOfBuildAreaPaths();
        this.trackingEvent = buildingPropertiesFactory.getTrackingEvent(this);
      }
      return this;
   }
   virtual void initVisibility(JObject rtsPlayerLayerInterface)
   {
        JObject advancedRTSPlayerLayerInterface;
        advancedRTSPlayerLayerInterface = ((JObject)(rtsPlayerLayerInterface));
        if (((bool (*)(void *))JR_method(advancedRTSPlayerLayerInterface, "isLocalPlayer"))(advancedRTSPlayerLayerInterface)) {
            this.local = true;
            this.addVisibility();
        } else {
            this.local = false;
        }
        AdvancedRTSGameLayer::initVisibility(rtsPlayerLayerInterface);
   }
   virtual void construct(JObject rtsPlayerLayerInterface)
   {
      TrackingEventHandler jtemp5;
        AdvancedRTSGameLayer::construct(rtsPlayerLayerInterface);
        jtemp5 = TrackingEventHandler_getInstance();
        jtemp5.addListenerInterface(this);
   }
   virtual void onMovement(TrackingEvent trackingEvent)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AdvancedRTSGameLayer layerInterface;
            layerInterface = ((AdvancedRTSGameLayer)(trackingEvent.getLayerInterface()));
            if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]) {
                layerInterface.onMovementFound(this.trackingEvent);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onMovement"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
   {
      Health jtemp6;
      Health jtemp7;
      PlayerQueue jtemp8;
      Health jtemp9;
        jtemp6 = this.getHealthInterface();
        if (jtemp6.isDamaged()) {
            this.setAnimationInterface(this.destroyAnimationInterface);
        }
        jtemp7 = this.getHealthInterface();
        if (!jtemp7.isAlive()) {
            if (this.isReadyForExplosion()) {
                int currentFrame;
                int size;
                currentFrame = this.destroyAnimationInterface.getFrame();
                size = this.destroyAnimationInterface.getSize() - 1;
                if (currentFrame == size && !this.timeDelayHelper.isTimeTNT()) {
                    jtemp9 = this.getHealthInterface();
                    if (!jtemp9.isAlive()) {
                        this.setDestroyed(true);
                    }
                } else {
                    this.destroyAnimationInterface.nextFrame();
                }
            } else {
                this.setAnimationInterface(this.destroyAnimationInterface);
                jtemp8 = SecondaryPlayerQueueFactory_getInstance();
                jtemp8.add(ExplosionBasicSound_getInstance());
                this.shakeListener.onSmallShakeEvent();
                this.vibration.vibrate(this.duration, 0, 0);
                this.timeDelayHelper.setStartTimeTNT();
                this.setReadyForExplosion(true);
            }
        } else {
            AdvancedRTSGameLayer::processBuiltTick(allBinaryLayerManager);
        }
        this.indexedButShouldBeRotationAnimationInterface.nextFrame();
   }
   int calculateEfficiency()
   {
        return this.efficiencyPerLevel;
   }
   virtual int getCost()
   {
      RTSLayerUtil jtemp10;
        int64 total;
        jtemp10 = RTSLayerUtil_getInstance();
        total = jtemp10.getCostExponential(((int64) (this.getLevel() * this.getBuildingLevelCost())));
        return ((int) total);
   }
   virtual int getDowngradeCost()
   {
      RTSLayerUtil jtemp11;
        int64 downgradeCost;
        jtemp11 = RTSLayerUtil_getInstance();
        downgradeCost = jtemp11.getCostExponential(((int64) ((this.getLevel() - 1) * this.getBuildingLevelCost())));
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Cost: ")), JR_ofLong(downgradeCost)), this, JR_lit("getDowngradeCost"));
        return ((int) downgradeCost) * 9 / 10;
   }
   virtual int getUpgradeCost()
   {
      RTSLayerUtil jtemp12;
        int64 upgradeCost;
        jtemp12 = RTSLayerUtil_getInstance();
        upgradeCost = jtemp12.getCostExponential(((int64) ((this.getLevel() + 1) * this.getBuildingLevelCost())));
        return ((int) upgradeCost);
   }
   virtual void downgrade()
   {
      Health jtemp13;
      Health jtemp14;
        AdvancedRTSGameLayer::downgrade();
        this.setProductivity(this.getProductivity() - 1);
        this.setEfficiency(this.getEfficiency() - this.calculateEfficiency());
        jtemp14 = this.getHealthInterface();
        jtemp13 = this.getHealthInterface();
        jtemp13.setMaxHealth(jtemp14.getMaxHealth() - ((this.getLevel() + 1) * 100));
   }
   virtual void upgrade()
   {
      Health jtemp15;
      Health jtemp16;
        AdvancedRTSGameLayer::upgrade();
        this.setProductivity(this.getProductivity() + 1);
        this.setEfficiency(this.getEfficiency() + this.calculateEfficiency());
        jtemp16 = this.getHealthInterface();
        jtemp15 = this.getHealthInterface();
        jtemp15.setMaxHealth(jtemp16.getMaxHealth() + (this.getLevel() * 100));
   }
   int getBuildingLevelCost()
   {
        return this.buildingLevelCost;
   }
   virtual void setBuildingLevelCost(int buildingLevelCost)
   {
        this.buildingLevelCost = buildingLevelCost;
   }
   virtual int getProductivity()
   {
        return this.productivity;
   }
   virtual void setProductivity(int productivity)
   {
        this.productivity = productivity;
   }
   virtual int getEfficiency()
   {
        return this.efficiency;
   }
   virtual void setEfficiency(int efficiency)
   {
        this.efficiency = efficiency;
   }
   void generateMoveOutOfBuildAreaPaths()
   {
      DirectionFactory jtemp17;
        BasicArrayList occupyList;
        BasicArrayList surroundList;
        Direction NO_DIRECTION;
        GeographicMapDirectionUtil geographicMapDirectionUtil;
        BasicArrayList pathsList;
        GeographicMapCellPosition occupyGeographicMapCellPosition;
        GeographicMapCellPosition surroundGeographicMapCellPosition;
        BasicArrayList list;
        occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        jtemp17 = DirectionFactory_getInstance();
        NO_DIRECTION = jtemp17.NO_DIRECTION;
        geographicMapDirectionUtil = GeographicMapDirectionUtil_getInstance();
        pathsList = null;
        occupyGeographicMapCellPosition = null;
        surroundGeographicMapCellPosition = null;
        list = null;
        { int index2; for (index2 = occupyList.size() - 1; index2 >= 0; index2--) {
            pathsList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            occupyGeographicMapCellPosition = ((GeographicMapCellPosition)(occupyList.get_(index2)));
            { int index; for (index = surroundList.size() - 1; index >= 0; index--) {
                surroundGeographicMapCellPosition = ((GeographicMapCellPosition)(surroundList.get_(index)));
                if (geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) != NO_DIRECTION) {
                    list = (BasicArrayListS { }).jinit_BasicArrayListS_1(1);
                    list.add(surroundGeographicMapCellPosition);
                    pathsList.add(list);
                }
            } }
            this.pathsHashtable.put(occupyGeographicMapCellPosition, pathsList);
        } }
   }
   virtual BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
   {
        BasicArrayList pathsList;
        pathsList = ((BasicArrayList)(this.pathsHashtable.get_(geographicMapCellPosition)));
        return pathsList;
   }
   virtual BasicArrayList getEndGeographicMapCellPositionList()
   {
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
   }
   virtual bool shouldHandleStartSameAsEnd()
   {
        return false;
   }
   virtual void paint(Graphics graphics)
   {
        if (this.isVisible()) {
            AdvancedRTSGameLayer::paint(graphics);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
        }
   }
   virtual void damage(int damage, int damageType)
   {
      Health jtemp18;
        AdvancedRTSGameLayer::damage(damage, damageType);
        this.damageFloaters.add(damage);
        if (damage > 0) {
            jtemp18 = this.getHealthInterface();
        jtemp18.damage(damage);
        }
   }
   virtual int getDamage(int damageType)
   {
        return 0;
   }
   virtual void addVisibility()
   {
      VisibleCellPositionsSingleton jtemp19;
      VisibleCellPositionsSingleton jtemp20;
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea;
        BasicArrayList occupyList;
        BasicArrayList surroundList;
        geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase;
        occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        jtemp19 = VisibleCellPositionsSingleton_getInstance();
        jtemp19.addStationaryCellPositions(occupyList);
        surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        jtemp20 = VisibleCellPositionsSingleton_getInstance();
        jtemp20.addStationaryCellPositions(surroundList);
   }
   virtual void removeVisibility()
   {
      VisibleCellPositionsSingleton jtemp21;
      VisibleCellPositionsSingleton jtemp22;
        BasicArrayList occupyList;
        BasicArrayList surroundList;
        occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        jtemp21 = VisibleCellPositionsSingleton_getInstance();
        jtemp21.removeStationaryCellPositions(occupyList);
        surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        jtemp22 = VisibleCellPositionsSingleton_getInstance();
        jtemp22.removeStationaryCellPositions(surroundList);
   }
   virtual void setDestroyed(bool destroyed)
   {
      DropCellPositionHistory jtemp23;
      TrackingEventHandler jtemp24;
      Health jtemp25;
      Health jtemp26;
      PlayerQueue jtemp27;
        AdvancedRTSGameLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            jtemp23 = DropCellPositionHistory_getInstance();
            jtemp23.removeAll(this);
            jtemp24 = TrackingEventHandler_getInstance();
            jtemp24.removeListener(this);
            if (this.local) {
                this.removeVisibility();
            }
            jtemp25 = this.getHealthInterface();
            if (!jtemp25.isAlive()) {
                int damage;
                jtemp26 = this.getHealthInterface();
                damage = jtemp26.getMaxHealth();
                if (damage > 10) {
                    jtemp27 = SecondaryPlayerQueueFactory_getInstance();
                    jtemp27.add(ExplosionBasicSound_getInstance());
                    if (damage < 100) {
                        this.shakeListener.onSmallShakeEvent();
                        this.vibration.vibrate(this.duration, 0, 0);
                    } else if (damage < 1000) {
                        this.shakeListener.onMediumShakeEvent();
                        this.vibration.vibrate(this.duration * 2, 0, 0);
                    } else if (damage < 3000) {
                        this.shakeListener.onLargeShakeEvent();
                        this.vibration.vibrate(this.duration * 4, 0, 0);
                    }
                }
            }
        }
   }
   virtual SelectionHudPaintable createHudPaintable()
   {
        BuildingInfoHudPaintable buildingInfoHudPaintable;
        buildingInfoHudPaintable = BuildingInfoHudPaintable_getInstance();
        buildingInfoHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        buildingInfoHudPaintable.setRtsLayer(this);
        return buildingInfoHudPaintable;
   }
   virtual SelectionHudPaintable getHudPaintable()
   {
        BuildingInfoHudPaintable buildingInfoHudPaintable;
        buildingInfoHudPaintable = BuildingInfoHudPaintable_getInstance();
        return buildingInfoHudPaintable;
   }
   virtual int getType()
   {
        return BuildingLayer_getStaticType();
   }
   virtual RotationAnimation getRotationAnimationInterface()
   {
        return AdvancedRTSGameLayer::getRotationAnimationInterface();
   }
   virtual void setFrame(int index)
   {
        AdvancedRTSGameLayer::setFrame(index);
   }
};


void BuildingLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BuildingLayer BuildingLayer_createSimulated()
{
      GroupFactory jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
        JObject nullAnimationInterfaceFactoryInterface;
        JObject nullIndexedAnimationInterfaceFactoryInterface;
        nullAnimationInterfaceFactoryInterface = NullAnimationFactory_getFactoryInstance();
        nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory_getFactoryInstance();
        jtemp1 = GroupFactory_getInstance();
        jtemp2 = StringUtil_getInstance();
        jtemp3 = StringUtil_getInstance();
        return (BuildingLayer { }).jinit_BuildingLayer_17((RemoteInfo_jclinit(), RemoteInfo_REMOTE_INFO), SimulatedBuildingPropertiesFactory_getInstance(), AdvancedRTSProperties_createPropertiesSimulated(), (void *)(jtemp1.NULL_GROUP_ARRAY), jtemp2.EMPTY_STRING, jtemp3.EMPTY_STRING, (Health_jclinit(), Health_NULL_HEALTH), NullRTSFormInputFactory_getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory_getFactoryInstance(), (RectangleFactory_jclinit(), RectangleFactory_SINGLETON), 0, 0);
}

int BuildingLayer_getStaticType()
{
        return 2;
}


