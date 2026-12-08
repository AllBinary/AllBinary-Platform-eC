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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MultiPlayerGameLayer"
import "TickableInterface"
import "GameInputInterface"
import "GameKeyEventSourceInterface"
import "RTSInterface"
import "PathFindingLayerInterface"
import "NullAnimationFactory"
import "AnimationInterfaceFactoryInterface"
import "NullIndexedAnimationFactory"
import "RemoteInfo"
import "GroupFactory"
import "StringUtil"
import "Health"
import "NullRTSFormInputFactory"
import "RectangleFactory"
import "TileLayerPositionIntoViewPosition"
import "GameInputProcessor"
import "InputFactory"
import "RTSLayer2LogHelper"
import "WaypointLogHelper"
import "Waypoint2LogHelper"
import "WaypointRunnableLogHelper"
import "RTSFormInput"
import "IndexedAnimation"
import "Animation"
import "TimeDelayHelper"
import "StdUtil"
import "ABHashtable"
import "GeographicMapCellPositionAreaBase"
import "GeographicMapCellPositionArea"
import "Group"
import "ProceduralAnimationInterfaceFactoryInterface"
import "Rectangle"
import "ViewPositionBase"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryTiledLayer"
import "AllBinaryGameLayerManager"
import "ViewPositionEventHandler"
import "AllBinaryLayer"
import "RTSPlayerLayerInterface"
import "ScrollSelectionForm"
import "GameInputProcessorUtil"
import "AllBinaryLayerManager"
import "TrackingEvent"
import "Graphics"
import "RTSLayerUtil"
import "LayerDistanceUtil"
import "WaypointBehaviorBase"
import "SelectionHudPaintable"
import "DestroyedLayerProcessor"
import "BasicArrayList"
import "CaptionAnimationHelperBase"
import "GeographicMapCellHistory"
import "GeographicMapCellPosition"
import "RotationAnimation"

public class RTSLayer : MultiPlayerGameLayer
{
public:
   bool debug;
   bool showMoreCaptionStates;
   GameInputProcessor * inputProcessorArray;
   RTSLayer2LogHelper rtsLayer2LogHelper;
   WaypointLogHelper waypointLogHelperP;
   Waypoint2LogHelper waypoint2LogHelperP;
   WaypointRunnableLogHelper waypointRunnableLogHelperP;
   RTSFormInput rtsFormInput;
   IndexedAnimation verticleBuildAnimationInterface;
   Animation rangeAnimation;
   Animation initRangeAnimation;
   Animation sensorRangeAnimation;
   Animation initSensorRangeAnimation;
   Animation baseAnimationInterface;
   TimeDelayHelper buildFrameTimeHelper;
   Animation buildAnimationInterface;
   Animation animationInterface;
   IndexedAnimation initAnimationInterface;
   IndexedAnimation indexedButShouldBeRotationAnimationInterface;
   IndexedAnimation emptyAnimationInterface;
   IndexedAnimation destroyAnimationInterface;
   TimeDelayHelper fireTimeHelper;
   JString rootName;
   ABHashtable hashtable;
   int BUILD_VALUE;
   GeographicMapCellPositionAreaBase geographicMapCellPositionAreaBase;
   Health healthInterface;
   int level;
   int maxLevel;
   int hackVerticleBuild;
   int slightAngle;
   int percentCompleteP;
   bool destroyed;
   bool selected;
   RTSLayerUtil rtsLayerUtil;
   LayerDistanceUtil layerDistanceUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TickableInterface") || !strcmp(jname, "GameInputInterface") || !strcmp(jname, "GameKeyEventSourceInterface") || !strcmp(jname, "RTSInterface") || !strcmp(jname, "PathFindingLayerInterface") || !strcmp(jname, "NamedInterface") || !strcmp(jname, "WaypointLayerInterface") || !strcmp(jname, "GroupInterfaceCompositeInterface") || !strcmp(jname, "DestroyableInterface") || MultiPlayerGameLayer::jimplements(jname);
   }

   void jfields_RTSLayer()
   {
      InputFactory jtemp4;
      StdUtil jtemp5;
    this.debug = true;
    this.showMoreCaptionStates = this.debug;
    jtemp4 = InputFactory_getInstance();
    this.inputProcessorArray = ((GameInputProcessor *) JR_newArray(sizeof(GameInputProcessor), jtemp4.MAX));
    this.rtsLayer2LogHelper = RTSLayer2LogHelper_getInstance();
    this.waypointLogHelperP = WaypointLogHelper_getInstance();
    this.waypoint2LogHelperP = Waypoint2LogHelper_getInstance();
    this.waypointRunnableLogHelperP = WaypointRunnableLogHelper_getInstance();
    this.buildFrameTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(50);
    this.fireTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(700);
    jtemp5 = StdUtil_getInstance();
    this.hashtable = jtemp5.createHashtable();
    this.BUILD_VALUE = 63;
    this.healthInterface = (Health_jclinit(), Health_NULL_HEALTH);
    this.level = 1;
    this.maxLevel = 1;
    this.hackVerticleBuild = this.BUILD_VALUE;
    this.slightAngle = 0;
    this.destroyed = false;
    this.selected = false;
    this.rtsLayerUtil = RTSLayerUtil_getInstance();
    this.layerDistanceUtil = LayerDistanceUtil_getInstance();
   }
   RTSLayer jinit_RTSLayer_16(RemoteInfo remoteInfo, Group * groupInterface, JString rootName, JString name, Health healthInterface, RTSFormInput rtsFormInput, JObject animationInterfaceFactoryInterface, JObject emptyAnimationInterfaceFactoryInterface, JObject baseAnimationInterfaceFactoryInterface, JObject buildAnimationInterfaceFactoryInterface, JObject verticleBuildAnimationInterfaceFactoryInterface, JObject proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y, ViewPositionBase viewPosition)
   {
      NullAnimationFactory jtemp6;
      {
        Animation animation;
        jinit_MultiPlayerGameLayer_5(remoteInfo, (void *)(groupInterface), name, rectangle, viewPosition);
        jfields_RTSLayer();
        this.initInputProcessors();
        this.rootName = rootName;
        this.healthInterface = healthInterface;
        this.rtsFormInput = rtsFormInput;
        this.setPosition(x, y, this.z);
        this.verticleBuildAnimationInterface = ((IndexedAnimation)(((Animation)((void * (*)(void *, int))JR_method(verticleBuildAnimationInterfaceFactoryInterface, "getInstance1"))(verticleBuildAnimationInterfaceFactoryInterface, 0))));
        this.buildAnimationInterface = ((Animation)((void * (*)(void *, int))JR_method(buildAnimationInterfaceFactoryInterface, "getInstance1"))(buildAnimationInterfaceFactoryInterface, 0));
        this.baseAnimationInterface = ((Animation)((void * (*)(void *, int))JR_method(baseAnimationInterfaceFactoryInterface, "getInstance1"))(baseAnimationInterfaceFactoryInterface, 0));
        this.emptyAnimationInterface = ((IndexedAnimation)(((Animation)((void * (*)(void *, int))JR_method(emptyAnimationInterfaceFactoryInterface, "getInstance1"))(emptyAnimationInterfaceFactoryInterface, 0))));
        this.indexedButShouldBeRotationAnimationInterface = ((IndexedAnimation)(((Animation)((void * (*)(void *, int))JR_method(animationInterfaceFactoryInterface, "getInstance1"))(animationInterfaceFactoryInterface, 0))));
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface;
        this.destroyAnimationInterface = ((IndexedAnimation)(((Animation)((void * (*)(void *, void *))JR_method(proceduralAnimationInterfaceFactoryInterface, "getInstanceAnimation"))(proceduralAnimationInterfaceFactoryInterface, this.indexedButShouldBeRotationAnimationInterface))));
        jtemp6 = NullAnimationFactory_getFactoryInstance();
        animation = jtemp6.getInstance1(0);
        this.rangeAnimation = animation;
        this.initRangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.initSensorRangeAnimation = animation;
        this.animationInterface = this.initAnimationInterface;
        this.geographicMapCellPositionAreaBase = (GeographicMapCellPositionArea { }).jinit_GeographicMapCellPositionArea_1(this);
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        AllBinaryTiledLayer tiledLayer;
        TileLayerPositionIntoViewPosition viewPosition2;
        MultiPlayerGameLayer::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        viewPosition2 = ((TileLayerPositionIntoViewPosition)(this.getViewPosition()));
        viewPosition2.setTiledLayer(tiledLayer);
        this.updateWaypointBehavior(geographicMapInterface);
   }
   virtual void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
   {
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
   }
   virtual void construct(JObject rtsPlayerLayerInterface)
   {
      ViewPositionEventHandler jtemp7;
        jtemp7 = ViewPositionEventHandler_getInstance();
        jtemp7.addListener(((AllBinaryLayer)(this)));
        this.animationInterface = this.buildAnimationInterface;
        this.hackVerticleBuild = 0;
   }
   virtual void select()
   {
        this.rangeAnimation = this.initRangeAnimation;
        this.sensorRangeAnimation = this.initSensorRangeAnimation;
        this.setSelected(true);
   }
   virtual void deselect()
   {
      NullAnimationFactory jtemp8;
        Animation animation;
        jtemp8 = NullAnimationFactory_getFactoryInstance();
        animation = jtemp8.getInstance1(0);
        this.rangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.setSelected(false);
   }
   virtual void setSelected(bool selected)
   {
        this.selected = selected;
   }
   virtual bool isSelected()
   {
        return this.selected;
   }
   virtual int getPercentComplete()
   {
        return this.percentCompleteP;
   }
   virtual ScrollSelectionForm getScrollSelectionForm()
   {
        return ScrollSelectionForm_getNullScrollSelectionForm();
   }
   virtual void initInputProcessors()
   {
        GameInputProcessorUtil_init((void *)(this.inputProcessorArray));
   }
   virtual void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
   {
        this.animationInterface = this.indexedButShouldBeRotationAnimationInterface;
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.isCompleted()) {
                this.processBuiltTick(allBinaryLayerManager);
            } else {
                this.build();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processTick"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void processInput(AllBinaryLayerManager layerManager)
   {
   }
   virtual void reload()
   {
   }
   virtual void onMovement(TrackingEvent trackingEvent)
   {
   }
   virtual void onMovementFound(TrackingEvent trackingEvent)
   {
   }
   virtual void paint(Graphics graphics)
   {
      Animation jtemp9;
        ViewPositionBase viewPosition;
        int viewX;
        int viewY;
        MultiPlayerGameLayer::paintFirst(graphics);
        viewPosition = this.getViewPosition();
        viewX = viewPosition.getX();
        viewY = viewPosition.getY();
        jtemp9 = this.getAnimationInterface();
        jtemp9.paintXY(graphics, viewX, viewY);
   }
   virtual void damage(int damage, int damageType)
   {
   }
   virtual int getSourceId()
   {
        return RTSLayer_id;
   }
   virtual void downgrade()
   {
        this.rtsLayerUtil.downgrade(this);
   }
   virtual void upgrade()
   {
        this.rtsLayerUtil.upgrade(this);
   }
   virtual bool isCompleted()
   {
        if (this.hackVerticleBuild < this.BUILD_VALUE) {
            return false;
        } else {
            return true;
        }
   }
   void build()
   {
      SelectionHudPaintable jtemp10;
        if (this.buildFrameTimeHelper.isTimeTNT()) {
            this.animationInterface = this.buildAnimationInterface;
            this.verticleBuildAnimationInterface.nextFrame();
            this.hackVerticleBuild++;
        }
        this.percentCompleteP = 100 * this.hackVerticleBuild / this.BUILD_VALUE;
        jtemp10 = this.getHudPaintable();
        jtemp10.updateInfo();
   }
   virtual bool isSelfUpgradeable()
   {
        return true;
   }
   virtual int getCost()
   {
        return this.rtsLayerUtil.getCost(this);
   }
   virtual int getDowngradeCost()
   {
        return this.rtsLayerUtil.getDowngradeCost(this);
   }
   virtual int getUpgradeCost()
   {
        return this.rtsLayerUtil.getUpgradeCost(this);
   }
   virtual bool isUpgradeable()
   {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isDowngradeable()
   {
        if (this.getLevel() > 1) {
            return true;
        } else {
            return false;
        }
   }
   virtual int getLevel()
   {
        return this.level;
   }
   virtual void setLevel(int level)
   {
        this.level = level;
   }
   virtual Animation getVerticleBuildAnimationInterface()
   {
        return this.verticleBuildAnimationInterface;
   }
   virtual Animation getAnimationInterface()
   {
        return this.animationInterface;
   }
   virtual void setAnimationInterface(Animation animationInterface)
   {
        this.animationInterface = animationInterface;
   }
   virtual void setTarget(JObject targetGameLayer)
   {
        int anotherTargetDistance;
        WaypointBehaviorBase waypointBehaviorBase;
        anotherTargetDistance = this.layerDistanceUtil.getDistance(((AllBinaryLayer)(this)), ((AllBinaryLayer)(targetGameLayer)));
        waypointBehaviorBase = this.getWaypointBehavior();
        waypointBehaviorBase.setTargetWithDistance(((JObject)(targetGameLayer)), anotherTargetDistance);
   }
   virtual SelectionHudPaintable createHudPaintable()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual SelectionHudPaintable getHudPaintable()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getMaxLevel()
   {
        return this.maxLevel;
   }
   virtual void setMaxLevel(int maxLevel)
   {
        this.maxLevel = maxLevel;
   }
   virtual Health getHealthInterface()
   {
        return this.healthInterface;
   }
   virtual void setHealthInterface(Health healthInterface)
   {
        this.healthInterface = healthInterface;
   }
   virtual RTSFormInput getRTSFormInput()
   {
        return this.rtsFormInput;
   }
   virtual bool isDestroyed()
   {
        return this.destroyed;
   }
   virtual void setDestroyed(bool destroyed)
   {
      BasicLayerProcessor jtemp11;
      ViewPositionEventHandler jtemp12;
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            jtemp11 = DestroyedLayerProcessor_getInstance();
            jtemp11.add(this);
            jtemp12 = ViewPositionEventHandler_getInstance();
            jtemp12.removeListener(this);
        }
   }
   virtual BasicArrayList getEndGeographicMapCellPositionList()
   {
        return this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
   }
   virtual GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea()
   {
        return this.geographicMapCellPositionAreaBase;
   }
   virtual bool shouldHandleStartSameAsEnd()
   {
        return true;
   }
   virtual void handleCost(JObject ownerLayer)
   {
   }
   virtual WaypointBehaviorBase getWaypointBehavior()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getParentLayer()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual RTSLayer2LogHelper getRTSLayer2LogHelper()
   {
        return this.rtsLayer2LogHelper;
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
        return false;
   }
   virtual CaptionAnimationHelperBase getCaptionAnimationHelper()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isShowMoreCaptionStates()
   {
        return this.showMoreCaptionStates;
   }
   virtual void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
   {
   }
   virtual GeographicMapCellPosition getCurrentGeographicMapCellPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPosition getTopLeftGeographicMapCellPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
   {
   }
   virtual void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
   {
   }
   virtual void setLoad(int resource)
   {
   }
   virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void trackTo(JString reason)
   {
   }
   virtual void trackToDXY(int dx, int dy)
   {
   }
   virtual bool isWaypointListEmptyOrOnlyTargets()
   {
        return false;
   }
   virtual TrackingEvent getTrackingEvent()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
   {
        return false;
   }
   virtual void allStop()
   {
   }
   virtual bool implmentsTickableInterface()
   {
        return true;
   }
   virtual bool implmentsGameInputInterface()
   {
        return true;
   }
   virtual JString getRootName()
   {
        return this.rootName;
   }
   virtual RotationAnimation getRotationAnimationInterface()
   {
        return ((RotationAnimation)(this.indexedButShouldBeRotationAnimationInterface));
   }
   virtual void setFrame(int index)
   {
      RotationAnimation jtemp13;
        jtemp13 = this.getRotationAnimationInterface();
        jtemp13.setFrame(index);
   }
   virtual void setRotationAnimationInterface(RotationAnimation rotationAnimationInterface)
   {
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface;
   }
};

int RTSLayer_id = 0;
int RTSLayer_MAIN_INDEX = 0;
int RTSLayer_SECONDARY_INDEX = 1;

void RTSLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

RTSLayer RTSLayer_createSimulatedInstance(RemoteInfo remoteInfo)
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
        return (RTSLayer { }).jinit_RTSLayer_16((RemoteInfo_jclinit(), RemoteInfo_REMOTE_INFO), (void *)(jtemp1.NULL_GROUP_ARRAY), jtemp2.EMPTY_STRING, jtemp3.EMPTY_STRING, (Health_jclinit(), Health_NULL_HEALTH), NullRTSFormInputFactory_getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory_getFactoryInstance(), (RectangleFactory_jclinit(), RectangleFactory_SINGLETON), 0, 0, (TileLayerPositionIntoViewPosition { }).jinit_TileLayerPositionIntoViewPosition_0());
}

int RTSLayer_getMinStaticType()
{
        return 1;
}

int RTSLayer_getMaxStaticType()
{
        return 4;
}

bool RTSLayer_isRTSLayer(AllBinaryLayer layerInterface)
{
        if (layerInterface.getType() >= RTSLayer_getMinStaticType() && layerInterface.getType() <= RTSLayer_getMaxStaticType()) {
            return true;
        }
        return false;
}


