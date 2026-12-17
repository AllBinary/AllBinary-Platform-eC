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
// package org.allbinary.game.layer.unit
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvancedRTSGameLayer"
import "BuildingEventListenerInterface"
import "TrackingEventListenerInterface"
import "BasicColorFactory"
import "GroupCommonFactory"
import "LayerPartialCellPositionsUtil"
import "LayerDistanceUtil"
import "AngleFactory"
import "CellPositionFactory"
import "VehicleProperties"
import "BasicDecimal"
import "TrackingEvent"
import "DamageFloaters"
import "Paintable"
import "Sound"
import "RotationAnimation"
import "NullIndexedAnimationFactory"
import "IndexedAnimation"
import "PathAnimation"
import "NullAnimationFactory"
import "Animation"
import "CaptionAnimationHelper"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "LayerCaptionResources"
import "CaptionAnimationHelperBase"
import "LayerInterfaceFactoryInterface"
import "BasicArrayListS"
import "BasicArrayList"
import "RTSLayerLogHelper"
import "NamedAngle"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "WaypointRTSFormInput"
import "CollidableUnitBehavior"
import "Features"
import "GameFeatureFactory"
import "NullPaintable"
import "PtsDamageFloaters"
import "HealthBar"
import "HealthBarTwodAnimation"
import "AllBinaryLayer"
import "BasicHudFactory"
import "LinePathRelativeAnimation"
import "RemoteInfo"
import "PathFindingLayerInterface"
import "AdvancedRTSProperties"
import "Group"
import "Health"
import "AnimationInterfaceFactoryInterface"
import "ProceduralAnimationInterfaceFactoryInterface"
import "Rectangle"
import "Direction"
import "ViewPositionBase"
import "AllBinaryGameLayerManager"
import "StdUtil"
import "ABHashtable"
import "Layer"
import "UnitWaypointBehavior2"
import "J2MEUtil"
import "NoCacheWaypoint"
import "AttackSound"
import "MultipassNoCacheWaypoint"
import "WaypointBase"
import "BasicGeographicMap"
import "TrackingEventHandler"
import "WaypointEventHandlerFactory"
import "BuildingEventHandler"
import "RTSPlayerLayerInterface"
import "BasicArrayListD"
import "VisibleCellPositionsSingleton"
import "GeographicMapCompositeInterface"
import "AllBinaryTiledLayer"
import "BasicGeographicMapCellPositionFactory"
import "RTSLayer2LogHelper"
import "RTSLayerSelectedLogHelper"
import "RTSLayer2SelectedLogHelper"
import "GeographicMapCellHistory"
import "BasicWeaponPart"
import "WeaponProperties"
import "AdjustedCircleAnimation"
import "SecondaryPlayerQueueFactory"
import "ExplosionBasicSound"
import "AllBinaryLayerManager"
import "GPoint"
import "RaceTrackGeographicMap"
import "GameKeyEvent"
import "VelocityProperties"
import "Canvas"
import "SpecialRightGameInputProcessor"
import "SpecialLeftGameInputProcessor"
import "SpecialFireGameInputProcessor"
import "SpecialDownGameInputProcessor"
import "SpecialUpGameInputProcessor"
import "GameKeyEventUtil"
import "AngleInfo"
import "SmallIntegerSingletonFactory"
import "SalvoInterface"
import "VehicleFrictionProperties"
import "WaypointBehaviorBase"
import "SensorActionFactory"
import "FrameUtil"
import "GameKeyEventFactory"
import "SteeringVisitor"
import "CommonPhoneStrings"
import "DropCellPositionHistory"
import "TiledLayerUtil"
import "Graphics"
import "BuildingLayer"
import "RTSLayerEvent"
import "CapitalEvent"
import "CapitalEventHandlerFactory"
import "RTSLayerHudPaintable"
import "SelectionHudPaintable"
import "UnitWaypointBehavior"

public class UnitLayer : AdvancedRTSGameLayer
{
public:
   BasicColorFactory basicColorFactory;
   GroupCommonFactory groupCommonFactory;
   LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
   LayerDistanceUtil layerDistanceUtil;
   AngleFactory angleFactory;
   CellPositionFactory cellPositionFactory;
   short maxResourceLoad;
   VehicleProperties vehicleProperties;
   BasicDecimal accelerationBasicDecimal;
   BasicDecimal decelerationBasicDecimal;
   TrackingEvent trackingEvent;
   DamageFloaters damageFloaters;
   Paintable damageFloatersPaintableInterface;
   Paintable healthBar;
   Sound moveSoundInterface;
   RotationAnimation initResourceAnimation;
   IndexedAnimation resourceAnimation;
   PathAnimation initPathAnimation;
   Animation pathAnimation;
   CaptionAnimationHelperBase captionAnimationHelper;
   RotationAnimation decalAnimation;
   JObject waypointLayerInterfaceFactoryInterface;
   int resourceLoad;
   int weaponRange;
   RTSLayerLogHelper rtsLogHelper;
   RotationAnimation rotationAnimationInterfaceP;
   NamedAngle movementAngle;
   GeographicMapCellPosition steeringInsideGeographicMapCellPosition;
   BasicArrayList sensorGeographicMapCellPositionList;
   CapitalEvent CAPITAL_EVENT;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BuildingEventListenerInterface") || !strcmp(jname, "TrackingEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || AdvancedRTSGameLayer::jimplements(jname);
   }

   void jfields_UnitLayer()
   {
      NullIndexedAnimationFactory jtemp1;
      NullAnimationFactory jtemp2;
      JObject jtemp3;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp4;
      LayerCaptionResources jtemp5;
    this.basicColorFactory = BasicColorFactory_getInstance();
    this.groupCommonFactory = GroupCommonFactory_getInstance();
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil_getInstance();
    this.layerDistanceUtil = LayerDistanceUtil_getInstance();
    this.angleFactory = AngleFactory_getInstance();
    this.cellPositionFactory = CellPositionFactory_getInstance();
    this.accelerationBasicDecimal = (BasicDecimal { }).jinit_BasicDecimal_1(1600);
    this.decelerationBasicDecimal = (BasicDecimal { }).jinit_BasicDecimal_1(-1000);
    jtemp1 = NullIndexedAnimationFactory_getFactoryInstance();
    this.resourceAnimation = ((IndexedAnimation)(jtemp1.getInstance1(0)));
    jtemp2 = NullAnimationFactory_getFactoryInstance();
    this.pathAnimation = jtemp2.getInstance1(0);
    jtemp5 = LayerCaptionResources_getInstance();
    jtemp4 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
    jtemp3 = jtemp4.get_(jtemp5.RESOURCE);
    this.captionAnimationHelper = (CaptionAnimationHelper { }).jinit_CaptionAnimationHelper_5(((Animation)((void * (*)(void *, int))JR_method(jtemp3, "getInstance1"))(jtemp3, 0)), -23, -25, 6, 0);
    this.resourceLoad = 0;
    this.rtsLogHelper = RTSLayerLogHelper_getInstance();
    this.movementAngle = this.angleFactory.NOT_ANGLE;
    this.steeringInsideGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.sensorGeographicMapCellPositionList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.CAPITAL_EVENT = (CapitalEvent { }).jinit_CapitalEvent_1(this);
   }
   UnitLayer jinit_UnitLayer_25(RemoteInfo remoteInfo, JObject parentLayer, AdvancedRTSProperties advancedRTSProperties, Group * groupInterface, JString rootName, JString name, VehicleProperties vehicleProperties, Health healthInterface, Integer maxResourceLoad, Sound moveSoundInterface, JObject waypointLayerInterfaceFactoryInterface, JObject animationInterfaceFactoryInterface, JObject emptyAnimationInterfaceFactoryInterface, JObject baseAnimationInterfaceFactoryInterface, JObject buildAnimationInterfaceFactoryInterface, JObject verticleBuildAnimationInterfaceFactoryInterface, JObject decalAnimationInterfaceFactoryInterface, JObject resourceAnimationInterfaceFactoryInterface, JObject proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, Direction direction, int x, int y, int z, ViewPositionBase viewPosition)
   {
      Features jtemp6;
      GameFeatureFactory jtemp7;
      Features jtemp8;
      GameFeatureFactory jtemp9;
      BasicHudFactory jtemp10;
      {
        jinit_AdvancedRTSGameLayer_18(remoteInfo, parentLayer, advancedRTSProperties, (void *)(groupInterface), rootName, name, healthInterface, (WaypointRTSFormInput { }).jinit_WaypointRTSFormInput_2((void *)(groupInterface), true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition);
        jfields_UnitLayer();
        this.setCollidableInferface((CollidableUnitBehavior { }).jinit_CollidableUnitBehavior_1(true));
        this.waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface;
        this.maxResourceLoad = maxResourceLoad.shortValue();
        this.moveSoundInterface = moveSoundInterface;
        jtemp7 = GameFeatureFactory_getInstance();
        jtemp6 = Features_getInstance();
        if (jtemp6.isFeature(jtemp7.DAMAGE_FLOATERS)) {
            this.damageFloaters = (PtsDamageFloaters { }).jinit_PtsDamageFloaters_1(this);
            this.damageFloatersPaintableInterface = this.damageFloaters;
        } else {
            this.damageFloatersPaintableInterface = NullPaintable_getInstance();
            this.damageFloaters = (DamageFloaters { }).jinit_DamageFloaters_0();
        }
        jtemp9 = GameFeatureFactory_getInstance();
        jtemp8 = Features_getInstance();
        if (jtemp8.isFeature(jtemp9.HEALTH_BARS)) {
            jtemp10 = BasicHudFactory_getInstance();
            this.healthBar = (HealthBar { }).jinit_HealthBar_4(this, this.getHealthInterface(), (HealthBarTwodAnimation { }).jinit_HealthBarTwodAnimation_2(((AllBinaryLayer)(this)), jtemp10.BOTTOMLEFT), -1);
        } else {
            this.healthBar = NullPaintable_getInstance();
        }
        this.decalAnimation = ((RotationAnimation)(((Animation)((void * (*)(void *, int))JR_method(decalAnimationInterfaceFactoryInterface, "getInstance1"))(decalAnimationInterfaceFactoryInterface, 0))));
        this.initResourceAnimation = ((RotationAnimation)(((Animation)((void * (*)(void *, int))JR_method(resourceAnimationInterfaceFactoryInterface, "getInstance1"))(resourceAnimationInterfaceFactoryInterface, 0))));
        this.initResourceAnimation.setFrameByDirection(direction);
        this.decalAnimation.setFrameByDirection(direction);
        this.rotationAnimationInterfaceP = ((RotationAnimation)(this.indexedButShouldBeRotationAnimationInterface));
        this.rotationAnimationInterfaceP.setFrameByDirection(direction);
        this.setMaxLevel(12);
        this.vehicleProperties = vehicleProperties;
        this.trackingEvent = (TrackingEvent { }).jinit_TrackingEvent_1(this);
        this.initPathAnimation = (PathAnimation { }).jinit_PathAnimation_2(this, LinePathRelativeAnimation_getInstance());
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        AdvancedRTSGameLayer::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        this.initPathAnimation.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
   }
   virtual void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
   {
      StdUtil jtemp11;
      WaypointBehaviorBase jtemp12;
        ABHashtable hashtable;
        Features features;
        WaypointBase waypoint;
        jtemp11 = StdUtil_getInstance();
        hashtable = jtemp11.createHashtable();
        hashtable.put(this.groupCommonFactory.ID, (void *)(this.getGroupInterface()));
        hashtable.put((Layer_jclinit(), Layer_ID), this);
        hashtable.put((AllBinaryGameLayerManager_jclinit(), AllBinaryGameLayerManager_ID), this.allBinaryGameLayerManagerP);
        this.setWaypointBehavior((UnitWaypointBehavior2 { }).jinit_UnitWaypointBehavior2_2(this, ((AdvancedRTSGameLayer)(((AllBinaryLayer)((void * (*)(void *, void *, int, int, int))JR_method(this.waypointLayerInterfaceFactoryInterface, "getNextInstance"))(this.waypointLayerInterfaceFactoryInterface, hashtable, this.x, this.y, this.z))))));
        features = Features_getInstance();
        waypoint = (J2MEUtil_isHTML() ? (MultipassNoCacheWaypoint { }).jinit_MultipassNoCacheWaypoint_2(this, AttackSound_getInstance()) : (NoCacheWaypoint { }).jinit_NoCacheWaypoint_2(this, AttackSound_getInstance()));
        jtemp12 = this.getWaypointBehavior();
        jtemp12.setWaypoint(waypoint);
        AdvancedRTSGameLayer::updateWaypointBehavior(geographicMapInterface);
        this.initRangeHack();
   }
   virtual void construct(JObject rtsPlayerLayerInterface)
   {
      TrackingEventHandler jtemp13;
      WaypointEventHandler jtemp14;
      BuildingEventHandler jtemp15;
      UnitWaypointBehavior jtemp16;
      UnitWaypointBehavior jtemp17;
      UnitWaypointBehavior jtemp18;
        AdvancedRTSGameLayer::construct(rtsPlayerLayerInterface);
        jtemp13 = TrackingEventHandler_getInstance();
        jtemp13.addListenerInterface(this);
        jtemp14 = WaypointEventHandlerFactory_getInstance1(this.getGroupInterface()[0]);
        jtemp14.addListenerInterface(this.getUnitWaypointBehavior());
        jtemp15 = BuildingEventHandler_getInstance();
        jtemp15.addListenerInterface(this);
        jtemp16 = this.getUnitWaypointBehavior();
        jtemp16.setCurrentPathGeographicMapCellPosition(this.getCurrentGeographicMapCellPosition());
        this.updateSensorGeographicMapCellPositionList();
        jtemp18 = this.getUnitWaypointBehavior();
        jtemp17 = this.getUnitWaypointBehavior();
        jtemp17.setLastPathGeographicMapCellPosition(jtemp18.getCurrentPathGeographicMapCellPosition());
   }
   virtual void updateSensorGeographicMapCellPositionList()
   {
      VisibleCellPositionsSingleton jtemp19;
        jtemp19 = VisibleCellPositionsSingleton_getInstance();
        if (jtemp19.shouldProcess()) {
            GeographicMapCellPosition currentGeographicMapCellPosition;
            int sensorRange;
            JObject geographicMapCompositeInterface;
            BasicGeographicMap geographicMapInterface;
            AllBinaryTiledLayer tiledLayer;
            int totalCells;
            BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
            int column;
            int row;
            int lastColumn;
            int lastRow;
            int firstColumn;
            int firstRow;
            currentGeographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
            this.sensorGeographicMapCellPositionList.clear();
            this.sensorGeographicMapCellPositionList.add(currentGeographicMapCellPosition);
            sensorRange = this.weaponRange * UnitLayer_SENSOR_RANGE_MULTIPLIER;
            geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
            geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
            tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
            totalCells = (sensorRange / tiledLayer.getCellHeight()) / 2;
            geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
            column = currentGeographicMapCellPosition.getColumn();
            row = currentGeographicMapCellPosition.getRow();
            lastColumn = column + totalCells;
            lastRow = row + totalCells;
            if (lastColumn > tiledLayer.getColumns()) {
                lastColumn = tiledLayer.getColumns();
            }
            if (lastRow > tiledLayer.getRows()) {
                lastRow = tiledLayer.getRows();
            }
            firstColumn = column - totalCells;
            firstRow = row - totalCells;
            if (firstColumn < 0) {
                firstColumn = 0;
            }
            if (firstRow < 0) {
                firstRow = 0;
            }
            { int index; for (index = lastColumn - 1; index >= firstColumn; index--) {
                { int index2; for (index2 = lastRow - 1; index2 >= firstRow; index2--) {
                    GeographicMapCellPosition geographicMapCellPosition;
                    geographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2);
                    if (!this.sensorGeographicMapCellPositionList.contains(geographicMapCellPosition)) {
                        this.sensorGeographicMapCellPositionList.add(geographicMapCellPosition);
                    }
                } }
            } }
        }
   }
   virtual BasicArrayList getSensorGeographicMapCellPositionList()
   {
        return this.sensorGeographicMapCellPositionList;
   }
   virtual void select()
   {
        this.pathAnimation = this.initPathAnimation;
        AdvancedRTSGameLayer::select();
   }
   virtual void deselect()
   {
      NullAnimationFactory jtemp20;
        jtemp20 = NullAnimationFactory_getFactoryInstance();
        this.pathAnimation = jtemp20.getInstance1(0);
        AdvancedRTSGameLayer::deselect();
   }
   virtual void setSelected(bool selected)
   {
        AdvancedRTSGameLayer::setSelected(selected);
        if (selected) {
            if (this.debug) {
                this.rtsLogHelper = RTSLayerSelectedLogHelper_getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper_getInstance();
        } else {
            if (this.debug) {
                this.rtsLogHelper = RTSLayerLogHelper_getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2LogHelper_getInstance();
        }
   }
   virtual void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
   {
        int closestIndex;
        int shortestDistance;
        int currentDistance;
        this.rtsLogHelper.setClosestGeographicMapCellHistory(this, pathsList);
        closestIndex = -1;
        shortestDistance = Integer_MAX_VALUE;
        currentDistance = Integer_MAX_VALUE;
        { int index; for (index = pathsList.size() - 1; index >= 0; index--) {
            BasicArrayList geographicMapCellPositionBasicArrayList;
            GeographicMapCellPosition geographicMapCellPosition;
            geographicMapCellPositionBasicArrayList = ((BasicArrayList)(pathsList.get_(index)));
            geographicMapCellPosition = ((GeographicMapCellPosition)(geographicMapCellPositionBasicArrayList.get_(geographicMapCellPositionBasicArrayList.size() - 1)));
            currentDistance = this.layerDistanceUtil.getDistanceAt(this, geographicMapCellPosition.getMidPoint());
            if (currentDistance < shortestDistance) {
                shortestDistance = currentDistance;
                closestIndex = index;
            }
        } }
        if (closestIndex >= 0) {
            BasicArrayList geographicMapCellPositionBasicArrayList;
            GeographicMapCellPosition geographicMapCellPosition;
            geographicMapCellPositionBasicArrayList = ((BasicArrayList)(pathsList.get_(closestIndex)));
            geographicMapCellPosition = ((GeographicMapCellPosition)(geographicMapCellPositionBasicArrayList.get_(0)));
            this.teleportTo(geographicMapCellPosition);
        }
   }
   virtual void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
   {
        geographicMapCellHistory.trackAll(geographicMapCellPositionBasicArrayList);
   }
   virtual void onMovement(TrackingEvent trackingEvent)
   {
      BasicArrayList jtemp21;
      UnitWaypointBehavior jtemp22;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AdvancedRTSGameLayer layerInterface;
            layerInterface = ((AdvancedRTSGameLayer)(trackingEvent.getLayerInterface()));
            if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]) {
                jtemp22 = this.getUnitWaypointBehavior();
                jtemp21 = jtemp22.getPossibleTargetList();
                jtemp21.add(layerInterface);
                layerInterface.onMovementFound(this.getTrackingEvent());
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
   virtual void onMovementFound(TrackingEvent trackingEvent)
   {
      BasicArrayList jtemp23;
      UnitWaypointBehavior jtemp24;
        AdvancedRTSGameLayer layerInterface;
        layerInterface = ((AdvancedRTSGameLayer)(trackingEvent.getLayerInterface()));
        if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]) {
            jtemp24 = this.getUnitWaypointBehavior();
            jtemp23 = jtemp24.getPossibleTargetList();
            jtemp23.add(layerInterface);
        }
   }
   virtual void initRangeHack()
   {
      UnitWaypointBehavior jtemp25;
        BasicWeaponPart basicWeaponPart;
        WeaponProperties weaponProperties;
        int sensorRange;
        basicWeaponPart = ((BasicWeaponPart)(this.getPartInterfaceArray()[0]));
        weaponProperties = basicWeaponPart.getWeaponProperties();
        this.weaponRange = weaponProperties.getRange();
        this.initRangeAnimation = AdjustedCircleAnimation_createW(this.weaponRange, this.weaponRange, this.getWidth(), this.basicColorFactory.GREEN);
        sensorRange = this.weaponRange * UnitLayer_SENSOR_RANGE_MULTIPLIER;
        this.initSensorRangeAnimation = AdjustedCircleAnimation_createW(sensorRange, sensorRange, this.getWidth(), this.basicColorFactory.RED);
        jtemp25 = this.getUnitWaypointBehavior();
        jtemp25.initRange(this.weaponRange);
        this.fireTimeHelper.delay = (((int) weaponProperties.getReloadTime()));
   }
   virtual void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
   {
      Health jtemp26;
      PlayerQueue jtemp27;
      Health jtemp28;
      UnitWaypointBehavior jtemp29;
        jtemp26 = this.getHealthInterface();
        if (!jtemp26.isAlive()) {
            if (this.isReadyForExplosion()) {
                int currentFrame;
                int size;
                currentFrame = this.destroyAnimationInterface.getFrame();
                size = this.destroyAnimationInterface.getSize() - 1;
                if (currentFrame == size) {
                    jtemp28 = this.getHealthInterface();
                    if (!jtemp28.isAlive()) {
                        this.setDestroyed(true);
                    }
                } else {
                    this.destroyAnimationInterface.nextFrame();
                }
            } else {
                this.setAnimationInterface(this.destroyAnimationInterface);
                jtemp27 = SecondaryPlayerQueueFactory_getInstance();
                jtemp27.add(ExplosionBasicSound_getInstance());
                this.shakeListener.onSmallShakeEvent();
                this.vibration.vibrate(this.duration, 0, 0);
                this.setReadyForExplosion(true);
            }
        } else {
            AdvancedRTSGameLayer::processBuiltTick(allBinaryLayerManager);
        }
        this.captionAnimationHelper.tick();
        jtemp29 = this.getUnitWaypointBehavior();
        jtemp29.processTick(allBinaryLayerManager);
   }
   virtual void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
   {
        GPoint point;
        point = geographicMapCellPosition.getMidPoint();
        this.setPosition(point.getX() - this.getHalfWidth(), point.getY() - this.getHalfHeight(), this.z);
   }
   virtual GeographicMapCellPosition getCurrentGeographicMapCellPosition()
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        GeographicMapCellPosition geographicMapCellPosition;
        RaceTrackGeographicMap raceTrackGeographicMap;
        geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(this.x + this.getHalfWidth(), this.y + this.getHalfHeight());
        raceTrackGeographicMap = ((RaceTrackGeographicMap)(geographicMapInterface));
        if (!raceTrackGeographicMap.isValid(geographicMapCellPosition)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Position is not really on the map: ")), JR_ofObject(geographicMapCellPosition))));
        }
        return geographicMapCellPosition;
   }
   virtual void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
        if (this.fireTimeHelper.isTimeTNT()) {
            this.fireAll(layerManager);
        } else {
            this.reload();
        }
   }
   virtual void left()
   {
        this.initResourceAnimation.previousRotation();
        this.decalAnimation.previousRotation();
        this.rotationAnimationInterfaceP.previousRotation();
   }
   virtual void right()
   {
        this.initResourceAnimation.nextRotation();
        this.decalAnimation.nextRotation();
        this.rotationAnimationInterfaceP.nextRotation();
   }
   virtual void down()
   {
      VehicleProperties jtemp30;
        VelocityProperties velocityProperties;
        jtemp30 = this.getVehicleProperties();
        velocityProperties = jtemp30.getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.decelerationBasicDecimal);
        }
   }
   virtual void up()
   {
      VehicleProperties jtemp31;
        VelocityProperties velocityProperties;
        jtemp31 = this.getVehicleProperties();
        velocityProperties = jtemp31.getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.accelerationBasicDecimal);
        }
   }
   virtual void initInputProcessors()
   {
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_RIGHT))] = (SpecialRightGameInputProcessor { }).jinit_SpecialRightGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_LEFT))] = (SpecialLeftGameInputProcessor { }).jinit_SpecialLeftGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM0))] = (SpecialFireGameInputProcessor { }).jinit_SpecialFireGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_POUND))] = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM0))];
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_DOWN))] = (SpecialDownGameInputProcessor { }).jinit_SpecialDownGameInputProcessor_1(this);
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_UP))] = (SpecialUpGameInputProcessor { }).jinit_SpecialUpGameInputProcessor_1(this);
        AdvancedRTSGameLayer::initInputProcessors();
   }
   virtual void processInput(AllBinaryLayerManager layerManager)
   {
      GameInputProcessor jtemp32;
        BasicArrayList list;
        int size;
        list = this.getGameKeyEventList();
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            int key;
            anyType = list.get_(index);
            key = GameKeyEventUtil_getKey(anyType);
            jtemp32 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), key)];
            jtemp32.processEvent(layerManager, (GameKeyEvent_jclinit(), GameKeyEvent_NONE));
        } }
        list.clear();
        this.groundFriction();
        this.move();
   }
   virtual void accelerate(BasicDecimal accelerate)
   {
      VelocityProperties jtemp33;
      VehicleProperties jtemp34;
      AngleInfo jtemp35;
        jtemp35 = this.rotationAnimationInterfaceP.getAngleInfoP();
        jtemp34 = this.getVehicleProperties();
        jtemp33 = jtemp34.getVelocityProperties();
        jtemp33.addVelocityi(accelerate.getUnscaled(), ((int) jtemp35.getAngle()), 90);
   }
   virtual void fireAll(AllBinaryLayerManager layerManager)
   {
      SmallIntegerSingletonFactory jtemp36;
      SmallIntegerSingletonFactory jtemp37;
      MathAngle jtemp38;
      AngleFactory jtemp39;
        AngleInfo angleInfo;
        int angle;
        JObject salvoInterface;
        angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        angle = ((int) (angleInfo.getAngle() + this.slightAngle));
        jtemp39 = AngleFactory_getInstance();
        jtemp38 = jtemp39.getAt(angle);
        jtemp36 = SmallIntegerSingletonFactory_getInstance();
        jtemp37 = SmallIntegerSingletonFactory_getInstance();
        this.hashtable.put(jtemp36.getAt(1), jtemp37.getAt(((int) jtemp38.getValue())));
        salvoInterface = ((JObject)(this.getPartInterfaceArray()[0]));
        ((void (*)(void *, void *, short, short))JR_method(salvoInterface, "process"))(salvoInterface, layerManager, ((short) angle), ((short) 90));
   }
   virtual void downgrade()
   {
        if (this.getLevel() > 1) {
            AdvancedRTSGameLayer::downgrade();
        }
   }
   virtual void upgrade()
   {
        AdvancedRTSGameLayer::upgrade();
        this.initRangeHack();
   }
   virtual void groundFriction()
   {
      VehicleProperties jtemp40;
      VehicleFrictionProperties jtemp41;
      VehicleProperties jtemp42;
      VehicleProperties jtemp43;
        VehicleFrictionProperties vehicleFrictionProperties;
        jtemp40 = this.getVehicleProperties();
        vehicleFrictionProperties = jtemp40.getVehicleFrictionProperties();
        jtemp43 = this.getVehicleProperties();
        jtemp42 = this.getVehicleProperties();
        jtemp41 = jtemp42.getVehicleFrictionProperties();
        jtemp41.friction(jtemp43.getVelocityProperties(), vehicleFrictionProperties.getTireFrictionNominator());
   }
   virtual void trackTo(JString reason)
   {
        WaypointBehaviorBase waypointBehaviorBase;
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition;
        GPoint point;
        int dx;
        int dy;
        waypointBehaviorBase = ((WaypointBehaviorBase)(this.waypointBehaviorBase));
        nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
        dx = (this.getXP() + this.getHalfWidth()) - point.getX();
        dy = (this.getYP() + this.getHalfHeight()) - point.getY();
        this.rtsLogHelper.trackTo(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason);
        this.trackToDXY(dx, dy);
   }
   virtual void trackToDXY(int dx, int dy)
   {
        int angleOfTarget;
        angleOfTarget = 0;
        this.trackToDXYTargetAngle(dx, dy, angleOfTarget);
   }
   bool turnTo(int dx, int dy, int targetAngle)
   {
      UnitWaypointBehavior jtemp44;
      SensorActionFactory jtemp45;
      FrameUtil jtemp46;
      BasicArrayList jtemp47;
      BasicArrayList jtemp48;
        WaypointBehaviorBase waypointBehaviorBase;
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition;
        bool evading;
        AngleInfo angleInfo;
        int angle;
        GameKeyEventFactory gameKeyEventFactory;
        waypointBehaviorBase = ((WaypointBehaviorBase)(this.waypointBehaviorBase));
        nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        evading = false;
        jtemp44 = this.getUnitWaypointBehavior();
        jtemp45 = SensorActionFactory_getInstance();
        if (jtemp44.getSensorAction() == jtemp45.EVADE) {
            this.rtsLogHelper.evade(this);
            evading = 1;
            targetAngle += 180;
        }
        angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        jtemp46 = FrameUtil_getInstance();
        angle = jtemp46.adjustAngleToFrameAngle(((int) angleInfo.getAngle()) - 270);
        this.rtsLogHelper.turnTo(this, dx, dy, angleInfo, angle, this.movementAngle, evading, targetAngle);
        gameKeyEventFactory = GameKeyEventFactory_getInstance();
        if (dx == 0 && dy == 0) {
            this.rtsLogHelper.doneMoving(this);
            return true;
        } else if ((((int) this.movementAngle.getValue())) == angle) {
            if (dx > 0 && this.movementAngle == this.angleFactory.LEFT) {
                this.rtsLogHelper.movingLeft(this);
                return false;
            }
            if (dx < 0 && this.movementAngle == this.angleFactory.RIGHT) {
                this.rtsLogHelper.movingRight(this);
                return false;
            }
            if (dy > 0 && this.movementAngle == this.angleFactory.UP) {
                this.rtsLogHelper.movingUp(this);
                return false;
            }
            if (dy < 0 && this.movementAngle == this.angleFactory.DOWN) {
                this.rtsLogHelper.movingDown(this);
                return false;
            }
            this.rtsLogHelper.currentMoveEnded(this);
            if (this.movementAngle == this.angleFactory.LEFT || this.movementAngle == this.angleFactory.RIGHT) {
                this.handleDeltalY(dx, dy);
            } else if (this.movementAngle == this.angleFactory.UP || this.movementAngle == this.angleFactory.DOWN) {
                this.handleDeltalX(dx, dy);
            }
            return true;
        } else {
            if (nextUnvisitedPathGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                int deltaAngle2;
                if (this.steeringInsideGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition) {
                    if (((dx) < 0 ? -(dx) : (dx)) > ((dy) < 0 ? -(dy) : (dy)) && dy != 0) {
                        this.handleDeltalY(dx, dy);
                    } else if (dx != 0) {
                        this.handleDeltalX(dx, dy);
                    } else {
                        this.handleDeltalY(dx, dy);
                    }
                }
                deltaAngle2 = this.movementAngle.getValue() - angle;
                if (deltaAngle2 > 0) {
                    this.rtsLogHelper.rotateRight(this);
                    jtemp48 = this.getGameKeyEventList();
                    jtemp48.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_RIGHT)));
                } else {
                    this.rtsLogHelper.rotateLeft(this);
                    jtemp47 = this.getGameKeyEventList();
                    jtemp47.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_LEFT)));
                }
                return true;
            } else {
                this.rtsLogHelper.noRotation(this);
            }
            return false;
        }
   }
   void handleDeltalX(int dx, int dy)
   {
        WaypointBehaviorBase waypointBehaviorBase;
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition;
        waypointBehaviorBase = ((WaypointBehaviorBase)(this.waypointBehaviorBase));
        nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dx > 0) {
            this.movementAngle = this.angleFactory.LEFT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.RIGHT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
   }
   void handleDeltalY(int dx, int dy)
   {
        WaypointBehaviorBase waypointBehaviorBase;
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition;
        waypointBehaviorBase = ((WaypointBehaviorBase)(this.waypointBehaviorBase));
        nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dy > 0) {
            this.movementAngle = this.angleFactory.UP;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.DOWN;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
   }
   void trackToDXYTargetAngle(int dx, int dy, int targetAngle)
   {
      UnitWaypointBehavior jtemp49;
        BasicArrayList list;
        jtemp49 = this.getUnitWaypointBehavior();
        list = jtemp49.getSteeringVisitorList();
        if (list.size() > 0) {
            { int index; for (index = list.size() - 1; index >= 0; index--) {
                SteeringVisitor steeringVisitor;
                JObject anyType;
                steeringVisitor = ((SteeringVisitor)(list.get_(index)));
                anyType = steeringVisitor.visit(this);
                if (anyType == null) {
                    list.removeAt(index);
                }
            } }
            this.fireOrMove();
        } else if (!this.turnTo(dx, dy, targetAngle)) {
            this.fireOrMove();
        }
   }
   virtual void fireOrMove()
   {
      UnitWaypointBehavior jtemp50;
      CommonPhoneStrings jtemp51;
      BasicArrayList jtemp52;
      TrackingEventHandler jtemp53;
      BasicArrayList jtemp54;
        GameKeyEventFactory gameKeyEventFactory;
        gameKeyEventFactory = GameKeyEventFactory_getInstance();
        jtemp50 = this.getUnitWaypointBehavior();
        if (jtemp50.needToMove()) {
            this.rtsLayer2LogHelper.steeringUp(this);
            if (this.showMoreCaptionStates && !this.captionAnimationHelper.isShowing()) {
                this.captionAnimationHelper.update((UnitLayer_jclinit(), UnitLayer_MOVE), this.basicColorFactory.GREEN);
            }
            jtemp54 = this.getGameKeyEventList();
            jtemp54.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_UP)));
        } else {
            jtemp51 = CommonPhoneStrings_getInstance();
            this.captionAnimationHelper.update(jtemp51.FIRE, this.basicColorFactory.RED);
            this.rtsLayer2LogHelper.steeringFireOrStop(this);
            this.allStop();
            jtemp52 = this.getGameKeyEventList();
            jtemp52.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_KEY_NUM0)));
            jtemp53 = TrackingEventHandler_getInstance();
            jtemp53.fireEvent(this.getTrackingEvent());
        }
   }
   virtual void move()
   {
      VehicleProperties jtemp55;
      BasicDecimal jtemp56;
      BasicDecimal jtemp57;
      UnitWaypointBehavior jtemp58;
      UnitWaypointBehavior jtemp59;
      DropCellPositionHistory jtemp60;
      DropCellPositionHistory jtemp61;
      UnitWaypointBehavior jtemp62;
      UnitWaypointBehavior jtemp63;
      UnitWaypointBehavior jtemp64;
      UnitWaypointBehavior jtemp65;
      TrackingEventHandler jtemp66;
      UnitWaypointBehavior jtemp67;
      PlayerQueue jtemp68;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            VelocityProperties velocityProperties;
            int64 velocityXScaled;
            int64 velocityYScaled;
            jtemp55 = this.getVehicleProperties();
            velocityProperties = jtemp55.getVelocityProperties();
            jtemp56 = velocityProperties.getVelocityXBasicDecimalP();
            velocityXScaled = ((int64) jtemp56.getScaled());
            jtemp57 = velocityProperties.getVelocityYBasicDecimalP();
            velocityYScaled = ((int64) jtemp57.getScaled());
            jtemp58 = this.getUnitWaypointBehavior();
            jtemp58.move();
            if (velocityXScaled != 0LL || velocityYScaled != 0LL) {
                JObject geographicMapCompositeInterface;
                BasicGeographicMap geographicMapInterface;
                GeographicMapCellPosition cellPosition;
                jtemp59 = this.getUnitWaypointBehavior();
                jtemp59.setMoving(true);
                geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
                geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
                this.layerPartialCellPositionsUtil.getAllDXY(geographicMapInterface, this, ((int) velocityXScaled), ((int) velocityYScaled), UnitLayer_getPartialpositionlist());
                jtemp60 = DropCellPositionHistory_getInstance();
                cellPosition = ((GeographicMapCellPosition)(jtemp60.getCellPositionWithDrop(UnitLayer_getPartialpositionlist())));
                if (cellPosition == this.cellPositionFactory.NONE) {
                    AllBinaryTiledLayer tiledLayer;
                    TiledLayerUtil tiledLayerUtil;
                    int x;
                    int y;
                    tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    tiledLayerUtil = TiledLayerUtil_getInstance();
                    x = this.x + ((int) velocityXScaled);
                    y = this.y + ((int) velocityYScaled);
                    x = tiledLayerUtil.keepOnMapX(tiledLayer, x, this.getWidth());
                    y = tiledLayerUtil.keepOnMapY(tiledLayer, y, this.getHeight());
                    this.setPosition(x, y, this.z);
                } else {
                    AllBinaryLayer allbinaryLayer;
                    jtemp61 = DropCellPositionHistory_getInstance();
                    allbinaryLayer = jtemp61.getLayerInterface(cellPosition);
                    jtemp62 = this.getUnitWaypointBehavior();
                    jtemp62.setMovingFromStopped(false);
                    jtemp63 = this.getUnitWaypointBehavior();
                    jtemp63.addBuildingChase(allbinaryLayer, cellPosition);
                }
            }
            jtemp64 = this.getUnitWaypointBehavior();
            if (jtemp64.isMoving()) {
                jtemp66 = TrackingEventHandler_getInstance();
                jtemp66.fireEvent(this.getTrackingEvent());
            } else {
                jtemp65 = this.getUnitWaypointBehavior();
                jtemp65.setMovingFromStopped(false);
            }
            jtemp67 = this.getUnitWaypointBehavior();
            if (jtemp67.isMovingFromStopped() && this.isVisible()) {
                jtemp68 = SecondaryPlayerQueueFactory_getInstance();
                jtemp68.add(this.moveSoundInterface);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("move"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void allStop()
   {
      VehicleProperties jtemp69;
      BasicDecimal jtemp70;
      BasicDecimal jtemp71;
        VelocityProperties velocityProperties;
        jtemp69 = this.getVehicleProperties();
        velocityProperties = jtemp69.getVelocityProperties();
        jtemp70 = velocityProperties.getVelocityXBasicDecimalP();
        jtemp70.setint(0);
        jtemp71 = velocityProperties.getVelocityYBasicDecimalP();
        jtemp71.setint(0);
   }
   virtual void paint(Graphics graphics)
   {
        if (this.isVisible()) {
            ViewPositionBase viewPosition;
            int viewX;
            int viewY;
            AdvancedRTSGameLayer::paint(graphics);
            viewPosition = this.getViewPosition();
            viewX = viewPosition.getX();
            viewY = viewPosition.getY();
            this.decalAnimation.paintXY(graphics, viewX, viewY);
            this.rangeAnimation.paintXY(graphics, viewX, viewY);
            this.sensorRangeAnimation.paintXY(graphics, viewX, viewY);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
            this.captionAnimationHelper.paintXY(graphics, viewX, viewY);
            this.pathAnimation.paintXY(graphics, viewX, viewY);
            this.resourceAnimation.paintXY(graphics, viewX, viewY);
        }
   }
   virtual void onBuildingEvent(RTSLayerEvent event)
   {
      UnitWaypointBehavior jtemp72;
        BuildingLayer buildingLayer;
        buildingLayer = ((BuildingLayer)(event.getRtsLayer()));
        jtemp72 = this.getUnitWaypointBehavior();
        jtemp72.moveAwayFromBuilding(buildingLayer);
   }
   virtual VehicleProperties getVehicleProperties()
   {
        return this.vehicleProperties;
   }
   virtual void damage(int damage, int damageType)
   {
      Health jtemp73;
        AdvancedRTSGameLayer::damage(damage, damageType);
        this.damageFloaters.add(damage);
        if (damage > 0) {
            jtemp73 = this.getHealthInterface();
            jtemp73.damage(damage);
        }
   }
   virtual int getDamage(int damageType)
   {
        return 0;
   }
   virtual void setDestroyed(bool destroyed)
   {
      WaypointEventHandler jtemp74;
      TrackingEventHandler jtemp75;
      BuildingEventHandler jtemp76;
      Health jtemp77;
      Health jtemp78;
      PlayerQueue jtemp79;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("setDestroyed"));
        AdvancedRTSGameLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            jtemp74 = WaypointEventHandlerFactory_getInstance1(this.getGroupInterface()[0]);
            jtemp74.removeListener(this.getUnitWaypointBehavior());
            jtemp75 = TrackingEventHandler_getInstance();
            jtemp75.removeListener(this);
            jtemp76 = BuildingEventHandler_getInstance();
            jtemp76.removeListener(this);
            jtemp77 = this.getHealthInterface();
            if (!jtemp77.isAlive()) {
                int damage;
                jtemp78 = this.getHealthInterface();
                damage = jtemp78.getMaxHealth();
                if (damage > 10) {
                    jtemp79 = SecondaryPlayerQueueFactory_getInstance();
                    jtemp79.add(ExplosionBasicSound_getInstance());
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
   virtual int getLoad()
   {
        return this.resourceLoad;
   }
   virtual void clearResourceAnimation()
   {
      NullIndexedAnimationFactory jtemp80;
        jtemp80 = NullIndexedAnimationFactory_getFactoryInstance();
        this.resourceAnimation = ((IndexedAnimation)(jtemp80.getInstance1(0)));
   }
   virtual void setLoad(int resource)
   {
        if (resource > 0) {
            this.resourceAnimation = this.initResourceAnimation;
        } else {
            this.clearResourceAnimation();
        }
        this.resourceLoad = resource;
   }
   virtual void addLoad(int resource)
   {
        this.resourceLoad += resource;
   }
   virtual void handleCost(JObject ownerLayer)
   {
      CapitalEventHandler jtemp81;
        if (this.getLoad() > 0) {
            this.CAPITAL_EVENT.setValue(this.getLoad());
            jtemp81 = CapitalEventHandlerFactory_getInstance1(((Group *)((void * (*)(void *))JR_method(ownerLayer, "getGroupInterface"))(ownerLayer))[0]);
            jtemp81.fireEvent(this.CAPITAL_EVENT);
            this.setLoad(0);
        }
   }
   virtual SelectionHudPaintable createHudPaintable()
   {
        RTSLayerHudPaintable rtsLayerHudPaintable;
        rtsLayerHudPaintable = RTSLayerHudPaintable_getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
   }
   virtual SelectionHudPaintable getHudPaintable()
   {
        RTSLayerHudPaintable rtsLayerHudPaintable;
        rtsLayerHudPaintable = RTSLayerHudPaintable_getInstance();
        return rtsLayerHudPaintable;
   }
   virtual int getType()
   {
        return 1;
   }
   virtual UnitWaypointBehavior getUnitWaypointBehavior()
   {
        return ((UnitWaypointBehavior)(this.getWaypointBehavior()));
   }
   virtual TrackingEvent getTrackingEvent()
   {
        return this.trackingEvent;
   }
   virtual CaptionAnimationHelperBase getCaptionAnimationHelper()
   {
        return this.captionAnimationHelper;
   }
   virtual bool isSelfUpgradeable()
   {
        return false;
   }
   virtual short getMaxResourceLoad()
   {
        return this.maxResourceLoad;
   }
};

BasicArrayList UnitLayer_partialPositionList;
int UnitLayer_SENSOR_RANGE_MULTIPLIER = 6;
JString UnitLayer_MOVE;

void UnitLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UnitLayer_partialPositionList = (BasicArrayListS { }).jinit_BasicArrayListS_1(4);
   
   UnitLayer_MOVE = JR_lit("Moving");
}

int UnitLayer_getStaticType()
{
        return 1;
}

BasicArrayList UnitLayer_getPartialpositionlist()
{
        return (UnitLayer_jclinit(), UnitLayer_partialPositionList);
}


