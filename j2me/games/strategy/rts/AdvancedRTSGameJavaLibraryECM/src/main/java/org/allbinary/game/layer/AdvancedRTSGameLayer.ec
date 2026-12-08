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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RTSLayer"
import "DestroyedEventListenerInterface"
import "NullAnimationFactory"
import "AnimationInterfaceFactoryInterface"
import "NullIndexedAnimationFactory"
import "RemoteInfo"
import "NullPathFindingLayer"
import "AdvancedRTSProperties"
import "GroupFactory"
import "StringUtil"
import "Health"
import "NullRTSFormInputFactory"
import "RectangleFactory"
import "TileLayerPositionIntoViewPosition"
import "ShakeAnimationListener"
import "AllBinaryVibrationME"
import "PathFindingLayerInterface"
import "NullTickable"
import "TickableInterface"
import "WaypointBehaviorBase"
import "Group"
import "RTSFormInput"
import "ProceduralAnimationInterfaceFactoryInterface"
import "Rectangle"
import "ViewPositionBase"
import "BasicGeographicMap"
import "AdvancedRTSPlayerLayerInterface"
import "GameTypeFactory"
import "RTSPlayerLayerInterface"
import "BuildingEventHandler"
import "DestroyedEventHandler"
import "RTSLayerUtil"
import "WaypointLogHelper"
import "Waypoint2LogHelper"
import "WaypointRunnableLogHelper"
import "GeographicMapCellPosition"
import "GeographicMapDirectionUtil"
import "Direction"
import "AngleInfo"
import "FrameUtil"
import "GameKeyEventFactory"
import "DirectionFactory"
import "Canvas"
import "AllBinaryLayer"
import "GeographicMapCompositeInterface"
import "BasicArrayList"
import "WaypointSelectedLogHelper"
import "Waypoint2SelectedLogHelper"
import "WaypointRunnableSelectedLogHelper"
import "WaypointBase"
import "DestroyedEvent"

public class AdvancedRTSGameLayer : RTSLayer
{
public:
   ShakeAnimationListener shakeListener;
   AllBinaryVibrationME vibration;
   int duration;
   JObject parentLayer;
   JObject waypointBehaviorBase;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DestroyedEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || RTSLayer::jimplements(jname);
   }

   void jfields_AdvancedRTSGameLayer()
   {
    this.parentLayer = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
    this.waypointBehaviorBase = NullTickable_getInstance();
   }
   AdvancedRTSGameLayer jinit_AdvancedRTSGameLayer_18(RemoteInfo remoteInfo, JObject parentLayer, AdvancedRTSProperties advancedRTSProperties, Group * groupInterface, JString rootName, JString name, Health healthInterface, RTSFormInput rtsFormInput, JObject animationInterfaceFactoryInterface, JObject emptyAnimationInterfaceFactoryInterface, JObject baseAnimationInterfaceFactoryInterface, JObject buildAnimationInterfaceFactoryInterface, JObject verticleBuildAnimationInterfaceFactoryInterface, JObject proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y, ViewPositionBase viewPosition)
   {
      {
        jinit_RTSLayer_16(remoteInfo, (void *)(groupInterface), rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition);
        jfields_AdvancedRTSGameLayer();
        this.setVisible(false);
        this.setWaypointBehavior((WaypointBehaviorBase { }).jinit_WaypointBehaviorBase_0());
        this.shakeListener = advancedRTSProperties.shakeListener;
        this.vibration = advancedRTSProperties.vibration;
        this.duration = advancedRTSProperties.duration;
        this.setParentLayer(parentLayer);
      }
      return this;
   }
   virtual void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
   {
      WaypointBase jtemp4;
      WaypointBehaviorBase jtemp5;
        RTSLayer::updateWaypointBehavior(geographicMapInterface);
        jtemp5 = this.getWaypointBehavior();
        jtemp4 = jtemp5.getWaypoint();
        jtemp4.setAllBinaryGameLayerManager(this.allBinaryGameLayerManagerP);
   }
   virtual void initVisibility(JObject rtsPlayerLayerInterface)
   {
      GameTypeFactory jtemp6;
        JObject advancedRTSPlayerLayerInterface;
        advancedRTSPlayerLayerInterface = ((JObject)(rtsPlayerLayerInterface));
        jtemp6 = GameTypeFactory_getInstance();
        if (((bool (*)(void *))JR_method(advancedRTSPlayerLayerInterface, "isLocalPlayer"))(advancedRTSPlayerLayerInterface) || ((GameType)((void * (*)(void *))JR_method(advancedRTSPlayerLayerInterface, "getGameType"))(advancedRTSPlayerLayerInterface)) == jtemp6.BOT) {
            this.setVisible(true);
        } else {
            this.setVisible(false);
        }
   }
   virtual void construct(JObject rtsPlayerLayerInterface)
   {
      BuildingEventHandler jtemp7;
      WaypointBehaviorBase jtemp8;
        RTSLayer::construct(rtsPlayerLayerInterface);
        this.initVisibility(rtsPlayerLayerInterface);
        jtemp8 = this.getWaypointBehavior();
        jtemp7 = BuildingEventHandler_getInstance();
        jtemp7.addListenerInterface(jtemp8.getWaypoint());
   }
   virtual void setDestroyed(bool destroyed)
   {
      BuildingEventHandler jtemp9;
      WaypointBehaviorBase jtemp10;
      BuildingEventHandler jtemp11;
      DestroyedEventHandler jtemp12;
      RTSLayerUtil jtemp13;
      WaypointBehaviorBase jtemp14;
        RTSLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            jtemp10 = this.getWaypointBehavior();
            jtemp9 = BuildingEventHandler_getInstance();
            jtemp9.removeListener(jtemp10.getWaypoint());
            jtemp11 = BuildingEventHandler_getInstance();
            jtemp11.removeListener(this);
            jtemp12 = DestroyedEventHandler_getInstance();
            jtemp12.addListener(this);
            jtemp14 = this.getWaypointBehavior();
            jtemp13 = RTSLayerUtil_getInstance();
            jtemp13.destroyAndClear(jtemp14.getOwnedWaypointList());
        }
   }
   virtual JObject getParentLayer()
   {
        return this.parentLayer;
   }
   virtual void setParentLayer(JObject parentLayer)
   {
        this.parentLayer = parentLayer;
   }
   virtual WaypointBehaviorBase getWaypointBehavior()
   {
        return ((WaypointBehaviorBase)(this.waypointBehaviorBase));
   }
   virtual void setWaypointBehavior(WaypointBehaviorBase unitWaypointHelper)
   {
        this.waypointBehaviorBase = unitWaypointHelper;
   }
   virtual WaypointLogHelper getWaypointLogHelper()
   {
        return this.waypointLogHelperP;
   }
   virtual Waypoint2LogHelper getWaypoint2LogHelper()
   {
        return this.waypoint2LogHelperP;
   }
   virtual WaypointRunnableLogHelper getWaypointRunnableLogHelper()
   {
        return this.waypointRunnableLogHelperP;
   }
   virtual bool shouldAddWaypointFromBuilding()
   {
        if (this.parentLayer != (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER)) {
            AdvancedRTSGameLayer parentAdvancedRTSGameLayer;
            parentAdvancedRTSGameLayer = ((AdvancedRTSGameLayer)(this.parentLayer));
            if (parentAdvancedRTSGameLayer.getType() != 1) {
                return true;
            }
        }
        return false;
   }
   virtual bool isWaypointListEmptyOrOnlyTargets()
   {
        if (this.getType() != 1) {
            return true;
        }
        return false;
   }
   virtual bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
   {
      GeographicMapDirectionUtil jtemp15;
      RotationAnimation jtemp16;
      FrameUtil jtemp17;
      DirectionFactory jtemp18;
      DirectionFactory jtemp19;
      DirectionFactory jtemp20;
      DirectionFactory jtemp21;
      BasicArrayList jtemp22;
      BasicArrayList jtemp23;
      BasicArrayList jtemp24;
      BasicArrayList jtemp25;
      BasicArrayList jtemp26;
      BasicArrayList jtemp27;
      BasicArrayList jtemp28;
      BasicArrayList jtemp29;
        GeographicMapCellPosition geographicMapCellPosition;
        Direction buildingDirection;
        AngleInfo angleInfo;
        int angle;
        GameKeyEventFactory gameKeyEventFactory;
        geographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
        jtemp15 = GeographicMapDirectionUtil_getInstance();
        buildingDirection = jtemp15.getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition, cellPosition);
        jtemp16 = this.getRotationAnimationInterface();
        angleInfo = jtemp16.getAngleInfoP();
        jtemp17 = FrameUtil_getInstance();
        angle = jtemp17.adjustAngleToFrameAngle(((int) angleInfo.getAngle()) + 90);
        gameKeyEventFactory = GameKeyEventFactory_getInstance();
        jtemp18 = DirectionFactory_getInstance();
        if (buildingDirection == jtemp18.UP) {
            this.rtsLayer2LogHelper.buildingAbove(this);
            if (angle > 180 && angle < 360) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                jtemp29 = this.getGameKeyEventList();
                jtemp29.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_LEFT)));
                if (angle <= 190) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                jtemp28 = this.getGameKeyEventList();
                jtemp28.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_RIGHT)));
                if (angle >= 170) {
                    return true;
                }
            }
        } else if (buildingDirection == jtemp19.DOWN) {
            this.rtsLayer2LogHelper.buildingDown(this);
            if (angle > 180 && angle < 360) {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                jtemp27 = this.getGameKeyEventList();
                jtemp27.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_RIGHT)));
                if (angle > 315) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                jtemp26 = this.getGameKeyEventList();
                jtemp26.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_LEFT)));
                if (angle < 45) {
                    return true;
                }
            }
        } else if (buildingDirection == jtemp20.LEFT) {
            this.rtsLayer2LogHelper.buildingLeft();
            if (angle > 90 && angle < 270) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                jtemp25 = this.getGameKeyEventList();
                jtemp25.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_LEFT)));
                if (angle < 135) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                jtemp24 = this.getGameKeyEventList();
                jtemp24.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_RIGHT)));
                if (angle > 45) {
                    return true;
                }
            }
        } else if (buildingDirection == jtemp21.RIGHT) {
            this.rtsLayer2LogHelper.buildingRight();
            if (angle > 90 && angle < 270) {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                jtemp23 = this.getGameKeyEventList();
                jtemp23.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_RIGHT)));
                if (angle > 225) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                jtemp22 = this.getGameKeyEventList();
                jtemp22.add(gameKeyEventFactory.getInstanceForKey(this, (Canvas_jclinit(), Canvas_LEFT)));
                if (angle < 315 && angle > 180) {
                    return true;
                }
            }
        } else {
            return true;
        }
        return false;
   }
   virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
   }
   virtual void setSelected(bool selected)
   {
        RTSLayer::setSelected(selected);
        if (this.debug) {
            if (selected) {
                this.waypointLogHelperP = WaypointSelectedLogHelper_getInstance();
                this.waypoint2LogHelperP = Waypoint2SelectedLogHelper_getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper_getInstance();
            } else {
                this.waypointLogHelperP = WaypointLogHelper_getInstance();
                this.waypoint2LogHelperP = Waypoint2LogHelper_getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableLogHelper_getInstance();
            }
        }
   }
   virtual void onDestroyed(DestroyedEvent destroyedEvent)
   {
      DestroyedEventHandler jtemp30;
      WaypointBehaviorBase jtemp31;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AllBinaryLayer layerInterface;
            layerInterface = destroyedEvent.getLayerInterface();
            if (layerInterface == this) {
                WaypointBase waypoint;
                jtemp30 = DestroyedEventHandler_getInstance();
                jtemp30.removeListener(this);
                jtemp31 = this.getWaypointBehavior();
                waypoint = ((WaypointBase)(jtemp31.getWaypoint()));
                waypoint.reset();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("onDestroyed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void AdvancedRTSGameLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AdvancedRTSGameLayer AdvancedRTSGameLayer_createSimulated()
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
        return (AdvancedRTSGameLayer { }).jinit_AdvancedRTSGameLayer_18((RemoteInfo_jclinit(), RemoteInfo_REMOTE_INFO), (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER), AdvancedRTSProperties_createPropertiesSimulated(), (void *)(jtemp1.NULL_GROUP_ARRAY), jtemp2.EMPTY_STRING, jtemp3.EMPTY_STRING, (Health_jclinit(), Health_NULL_HEALTH), NullRTSFormInputFactory_getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory_getFactoryInstance(), (RectangleFactory_jclinit(), RectangleFactory_SINGLETON), 0, 0, (TileLayerPositionIntoViewPosition { }).jinit_TileLayerPositionIntoViewPosition_0());
}


