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
import "UnitWaypointBehavior"
import "LogUtil"
import "UnitWaypointStrings"
import "BasicColorFactory"
import "LayerDistanceUtil"
import "PathFindingThreadPool"
import "ThreadPool"
import "TimeDelayHelper"
import "BasicArrayList"
import "WaypointPathRunnableBase"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "CollidableDestroyableDamageableLayer"
import "BasicArrayListD"
import "Features"
import "J2MEUtil"
import "WaypointPathRunnable"
import "MultipassWaypointPathRunnable"
import "UnitLayer"
import "AdvancedRTSGameLayer"
import "AllBinaryLayerManager"
import "PathFindingLayerInterface"
import "WaypointBase"
import "GPoint"
import "RTSLayer"
import "TrackingEventHandler"
import "StringMaker"
import "SteeringVisitor"
import "AllBinaryLayer"
import "NullUtil"
import "BooleanFactory"
import "CommonStrings"

public class UnitWaypointBehavior2 : UnitWaypointBehavior
{
public:
   LogUtil logUtil;
   UnitWaypointStrings unitWaypointStrings;
   BasicColorFactory basicColorFactory;
   LayerDistanceUtil layerDistanceUtil;
   ThreadPool pathFindingThreadPool;
   TimeDelayHelper progressTimeDelayHelper;
   BasicArrayList wanderPathsList;
   WaypointPathRunnableBase waypointPathRunnable;
   int sensorRange;
   int closeRange;
   GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition;
   GeographicMapCellPosition afterNextUnvisitedPathGeographicMapCellPosition;
   bool waitingOnTargetPath;
   bool waitingOnWaypointPath;
   CollidableDestroyableDamageableLayer targetWithoutCachedPathLayerInterface;
   UnitWaypointBehavior2_BuildingSteeringVisitor buildingSteeringVisitor;

   void jfields_UnitWaypointBehavior2()
   {
    this.logUtil = LogUtil_getInstance();
    this.unitWaypointStrings = UnitWaypointStrings_getInstance();
    this.basicColorFactory = BasicColorFactory_getInstance();
    this.layerDistanceUtil = LayerDistanceUtil_getInstance();
    this.pathFindingThreadPool = PathFindingThreadPool_getInstance();
    this.sensorRange = 0;
    this.closeRange = 0;
    this.nextUnvisitedPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.afterNextUnvisitedPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer_getNullInstance();
    this.buildingSteeringVisitor = (UnitWaypointBehavior2_BuildingSteeringVisitor { jouter_UnitWaypointBehavior2_BuildingSteeringVisitor = this }).jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0();
   }
   UnitWaypointBehavior2 jinit_UnitWaypointBehavior2_2(UnitLayer ownerAdvancedRTSGameLayer, AdvancedRTSGameLayer fakeWaypoint)
   {
      {
        Features features;
        jinit_UnitWaypointBehavior_2(ownerAdvancedRTSGameLayer, fakeWaypoint);
        jfields_UnitWaypointBehavior2();
        this.progressTimeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(5000);
        this.wanderPathsList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        features = Features_getInstance();
        this.waypointPathRunnable = (J2MEUtil_isHTML() ? (MultipassWaypointPathRunnable { }).jinit_MultipassWaypointPathRunnable_0() : (WaypointPathRunnable { }).jinit_WaypointPathRunnable_0());
      }
      return this;
   }
   virtual void initRange(int weaponRange)
   {
        UnitWaypointBehavior::initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = weaponRange * 4;
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
   }
   virtual GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition()
   {
        return this.nextUnvisitedPathGeographicMapCellPosition;
   }
   virtual bool isRunning()
   {
        if (this.waypointPathRunnable.isRunning()) {
            return true;
        } else {
            return false;
        }
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
        if (this.waypointPathRunnable.isRunning()) {
            if (this.waypointPathsListP != (UnitWaypointBehavior2_jclinit(), UnitWaypointBehavior2_runningWaypointPathList)) {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(((AdvancedRTSGameLayer)(this.waypointPathRunnable.getTargetLayer())));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Should not happen")));
                }
            } else {
                return;
            }
        }
        this.processTargetList();
        if (!this.waypointPathRunnable.isRunning()) {
            this.processWaypoint();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.processTargeting();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress();
        } else {
            return;
        }
   }
   void onEnemyMovement(AdvancedRTSGameLayer layerInterface)
   {
        int anotherTargetDistance;
        anotherTargetDistance = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface);
        if (layerInterface == this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
   }
   void processPossibleTarget(AdvancedRTSGameLayer layerInterface, int anotherTargetDistance)
   {
        bool isShorterThanCurrentTargetDistance;
        bool isCurrentTargetDestroyed;
        isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        isCurrentTargetDestroyed = this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget_2(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget_2(layerInterface, anotherTargetDistance);
        }
   }
   void teleportIfNoProgress()
   {
      JObject jtemp1;
      TimeDelayHelper jtemp2;
      BasicArrayList jtemp3;
        jtemp1 = this.associatedAdvancedRTSGameLayer.getParentLayer();
        if (this.isTrackingWaypoint() || ((bool (*)(void *))JR_method(jtemp1, "isDestroyed"))(jtemp1)) {
            if (this.progressTimeDelayHelper.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPosition);
            }
            jtemp2 = this.getCompleteTimeDelayHelper();
            if (jtemp2.isTimeTNT()) {
                GeographicMapCellPosition geographicMapCellPosition;
                jtemp3 = this.currentGeographicMapCellHistoryP.getTracked();
                geographicMapCellPosition = ((GeographicMapCellPosition)(jtemp3.get_(this.currentGeographicMapCellHistoryP.getSize() - 1)));
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
   }
   void setTarget_2(AdvancedRTSGameLayer layerInterface, int anotherTargetDistance)
   {
      CaptionAnimationHelperBase jtemp4;
      BasicColorFactory jtemp5;
      WaypointBehaviorBase jtemp6;
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        jtemp5 = BasicColorFactory_getInstance();
        jtemp4 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
        jtemp4.update(this.unitWaypointStrings.TARGET, jtemp5.GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(layerInterface);
        this.setTrackingWaypoint(false);
        this.targetList.clear();
        if (!this.isCloseRange(layerInterface, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            GeographicMapCellPosition geographicMapCellPosition;
            JObject pathFindingLayerInterface;
            WaypointBase waypoint;
            BasicArrayList list;
            geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            pathFindingLayerInterface = (((JObject)(this.currentTargetLayerInterfaceP)));
            jtemp6 = ((WaypointBehaviorBase)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getWaypointBehavior"))(pathFindingLayerInterface));
            waypoint = jtemp6.getWaypoint();
            list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP == null) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
   }
   void setTargetPath()
   {
      CaptionAnimationHelperBase jtemp7;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(this.associatedAdvancedRTSGameLayer);
                jtemp7 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
                jtemp7.update(this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            if (this.currentTargetLayerInterfaceP == this.waypointPathRunnable.getTargetLayer()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
   }
   virtual void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
   {
        this.setCurrentPathGeographicMapCellPosition((SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION));
        this.nextUnvisitedPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        UnitWaypointBehavior::setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
   }
   void processWaypoint()
   {
      WaypointBase jtemp8;
      WaypointBehaviorBase jtemp9;
      CaptionAnimationHelperBase jtemp10;
      WaypointBase jtemp11;
      WaypointBehaviorBase jtemp12;
      CaptionAnimationHelperBase jtemp13;
      CaptionAnimationHelperBase jtemp14;
        int size;
        size = this.targetList.size();
        if (size > 0) {
            AdvancedRTSGameLayer targetLayer;
            targetLayer = ((AdvancedRTSGameLayer)(this.targetList.get_(0)));
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                jtemp14 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
                jtemp14.update(this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory.YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED);
            } else {
                GeographicMapCellPosition geographicMapCellPosition;
                geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance()) {
                        AdvancedRTSGameLayer oldWaypointLayer;
                        oldWaypointLayer = ((AdvancedRTSGameLayer)(this.currentTargetLayerInterfaceP));
                        jtemp12 = oldWaypointLayer.getWaypointBehavior();
                        jtemp11 = jtemp12.getWaypoint();
                        jtemp11.visit(this.associatedAdvancedRTSGameLayer);
                        jtemp13 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
                        jtemp13.update(this.unitWaypointStrings.ALL_VISITED_SHORT, this.basicColorFactory.GREEN);
                        this.removeWaypoint(((AdvancedRTSGameLayer)(this.currentTargetLayerInterfaceP)), this.unitWaypointStrings.ALL_VISITED);
                    }
                } else if (this.currentTargetLayerInterfaceP == null || this.waypointOverridesAttacking) {
                    BasicArrayList list;
                    jtemp9 = targetLayer.getWaypointBehavior();
                    jtemp8 = jtemp9.getWaypoint();
                    list = jtemp8.getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP == null) {
                        this.waitingOnWaypointPath = 1;
                        jtemp10 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
                        jtemp10.update(this.unitWaypointStrings.THINKING, this.basicColorFactory.GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
   }
   void wander()
   {
      CaptionAnimationHelperBase jtemp15;
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(this.associatedAdvancedRTSGameLayer);
            jtemp15 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
            jtemp15.update(this.unitWaypointStrings.WANDERING, this.basicColorFactory.RED);
            this.wanderPathsList.clear();
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings.NEXT_PATH_NODE);
   }
   bool visitIfAtMidPoint(GeographicMapCellPosition geographicMapCellPosition)
   {
        UnitLayer unitLayer;
        unitLayer = this.associatedAdvancedRTSGameLayer;
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && this.nextUnvisitedPathGeographicMapCellPosition == geographicMapCellPosition) {
            GPoint point;
            GPoint afterNextPoint;
            bool beyondMidPoint;
            point = geographicMapCellPosition.getMidPoint();
            afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            beyondMidPoint = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()) {
                    beyondMidPoint = 0;
                }
            } else {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()) {
                    beyondMidPoint = 0;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()) {
                    beyondMidPoint = 0;
                }
            } else {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()) {
                    beyondMidPoint = 0;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
   }
   void processTargetList()
   {
      BasicArrayList jtemp16;
      BasicArrayList jtemp17;
      BasicArrayList jtemp18;
      CaptionAnimationHelperBase jtemp19;
      BasicArrayList jtemp20;
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer_getNullInstance();
        jtemp18 = this.getPossibleTargetList();
        { int index; for (index = jtemp18.size() - 1; index >= 0; index--) {
            AdvancedRTSGameLayer layerInterface;
            jtemp16 = this.getPossibleTargetList();
            layerInterface = ((AdvancedRTSGameLayer)(jtemp16.get_(index)));
            if (layerInterface.isDestroyed()) {
                jtemp17 = this.getPossibleTargetList();
                jtemp17.remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
        } }
        if (this.targetWithoutCachedPathLayerInterface != CollidableDestroyableDamageableLayer_getNullInstance()) {
            this.waitingOnTargetPath = 1;
            jtemp19 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
            jtemp19.update(this.unitWaypointStrings.THINKING_ABOUT_TARGET, this.basicColorFactory.GREEN);
            this.runWaypointPathTask(((AdvancedRTSGameLayer)(this.currentTargetLayerInterfaceP)));
        }
        jtemp20 = this.getPossibleTargetList();
        jtemp20.clear();
   }
   void processTargeting()
   {
      JObject jtemp21;
      CaptionAnimationHelperBase jtemp22;
      CaptionAnimationHelperBase jtemp23;
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint())) {
            int dx;
            int dy;
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(this.associatedAdvancedRTSGameLayer);
                jtemp23 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
                jtemp23.update(this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            dx = 0;
            dy = 0;
            if (this.isTrackingWaypoint()) {
                GPoint point;
                this.updateCurrentPathGeographicMapCellPosition();
                point = this.nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
                dx = this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth() - point.getX();
                dy = this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight() - point.getY();
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth());
                dy = (this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight());
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            jtemp21 = this.associatedAdvancedRTSGameLayer.getParentLayer();
            if (((bool (*)(void *))JR_method(jtemp21, "isDestroyed"))(jtemp21)) {
                this.wander();
            } else {
                if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
                    jtemp22 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
                    jtemp22.update(this.unitWaypointStrings.STOP, this.basicColorFactory.YELLOW);
                }
                this.associatedAdvancedRTSGameLayer.allStop();
            }
        }
   }
   void updateCurrentPathGeographicMapCellPosition()
   {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getFirstUnvisited();
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPosition);
        if (this.getCurrentPathGeographicMapCellPosition() != this.nextUnvisitedPathGeographicMapCellPosition) {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
   }
   void setWaypointPath(AdvancedRTSGameLayer waypointLayer)
   {
      WaypointBase jtemp24;
      WaypointBehaviorBase jtemp25;
      CaptionAnimationHelperBase jtemp26;
        if (this.waypointPathsListP.size() != 0) {
            int MAX;
            this.setCurrentTargetLayerInterface(waypointLayer);
            MAX = Integer_MAX_VALUE;
            this.setCurrentTargetDistance(MAX);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            jtemp25 = waypointLayer.getWaypointBehavior();
            jtemp24 = jtemp25.getWaypoint();
            jtemp24.visit(this.associatedAdvancedRTSGameLayer);
            jtemp26 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
            jtemp26.update(this.unitWaypointStrings.ALREADY_THERE_SHORT, this.basicColorFactory.YELLOW);
            this.removeWaypoint(waypointLayer, this.unitWaypointStrings.ALREADY_THERE);
        }
   }
   void runWaypointPathTask(AdvancedRTSGameLayer waypointLayer)
   {
        this.setWaypointPathsList((UnitWaypointBehavior2_jclinit(), UnitWaypointBehavior2_runningWaypointPathList));
        if (this.waypointPathRunnable.isRunning()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Should never be running here")));
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTask(this.waypointPathRunnable);
   }
   void removeWaypoint(RTSLayer waypointLayer, JString reason)
   {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetList.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetList);
        if (this.currentTargetLayerInterfaceP == waypointLayer) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
   }
   virtual void clearTarget()
   {
      TrackingEventHandler jtemp27;
        int MAX;
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer_getNullInstance());
        this.setTrackingWaypoint(false);
        MAX = Integer_MAX_VALUE;
        this.setCurrentTargetDistance(MAX);
        jtemp27 = TrackingEventHandler_getInstance();
        jtemp27.fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
   }
   virtual bool isWaypointListEmptyOrOnlyTargets()
   {
        BasicArrayList list;
        list = this.targetList;
        if (list.size() == 0) {
            return true;
        }
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            AdvancedRTSGameLayer layerInterface;
            layerInterface = ((AdvancedRTSGameLayer)(list.get_(index)));
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
        } }
        return true;
   }
   bool isCloseRange(AdvancedRTSGameLayer layerInterface, int targetDistance)
   {
        return targetDistance < this.closeRange + layerInterface.getHalfHeight();
   }
   virtual bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance)
   {
        return targetDistance < this.sensorRange + layerInterface.getHalfHeight();
   }
   virtual JString getCurrentTargetingStateString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance()) {
            stringBuffer.append((UnitWaypointBehavior2_jclinit(), UnitWaypointBehavior2_TARGET_LAYER));
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(JR_lit(" with "));
            stringBuffer.append((UnitWaypointBehavior2_jclinit(), UnitWaypointBehavior2_TARGET_DISTANCE));
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        return stringBuffer.toString();
   }
   virtual void addWaypointFromUser(AdvancedRTSGameLayer advancedRTSGameLayer)
   {
        if (advancedRTSGameLayer.isDestroyed()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Trying to add a dead: ")), JR_ofObject(advancedRTSGameLayer))));
        }
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetList.clear();
        this.targetList.add(advancedRTSGameLayer);
        this.clearTarget();
   }
   virtual void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
   {
      BasicArrayList jtemp36;
      BasicArrayList jtemp37;
      BasicArrayList jtemp38;
      BasicArrayList jtemp39;
      BasicArrayList jtemp40;
        jtemp36 = this.buildingSteeringVisitor.getList();
        if (!jtemp36.contains(allbinaryLayer)) {
            jtemp37 = this.buildingSteeringVisitor.getList();
            jtemp37.add(allbinaryLayer);
            jtemp38 = this.buildingSteeringVisitor.getPositionList();
            jtemp38.add(cellPosition);
        }
        jtemp39 = this.getSteeringVisitorList();
        if (!jtemp39.contains(this.buildingSteeringVisitor)) {
            jtemp40 = this.getSteeringVisitorList();
            jtemp40.add(this.buildingSteeringVisitor);
        }
   }
   bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
   {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
   }
};

BasicArrayList UnitWaypointBehavior2_runningWaypointPathList;
JString UnitWaypointBehavior2_TARGET_DISTANCE;
JString UnitWaypointBehavior2_TARGET_LAYER;

void UnitWaypointBehavior2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UnitWaypointBehavior2_runningWaypointPathList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   
   UnitWaypointBehavior2_TARGET_DISTANCE = JR_lit("Target Distance");
   
   UnitWaypointBehavior2_TARGET_LAYER = JR_lit("Target Layer");
}

public class UnitWaypointBehavior2_BuildingSteeringVisitor : SteeringVisitor
{
public:
   BasicArrayList positionList;
   UnitWaypointBehavior2 jouter_UnitWaypointBehavior2_BuildingSteeringVisitor;

   void jfields_UnitWaypointBehavior2_BuildingSteeringVisitor()
   {
        this.positionList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   UnitWaypointBehavior2_BuildingSteeringVisitor jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_0()
   {
      jinit_SteeringVisitor_0();
      jfields_UnitWaypointBehavior2_BuildingSteeringVisitor();
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      BasicArrayList jtemp28;
      BasicArrayList jtemp29;
      BasicArrayList jtemp30;
      BasicArrayList jtemp31;
      NullUtil jtemp32;
      BooleanFactory jtemp33;
      NullUtil jtemp34;
      NullUtil jtemp35;
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                jtemp28 = this.getList();
                if (jtemp28.size() > 0) {
                    AllBinaryLayer allbinaryLayer;
                    GeographicMapCellPosition cellPosition;
                    bool clear;
                    jtemp29 = this.getList();
                    allbinaryLayer = ((AllBinaryLayer)(jtemp29.get_(0)));
                    jtemp30 = this.getPositionList();
                    cellPosition = ((GeographicMapCellPosition)(jtemp30.get_(0)));
                    clear = this.jouter_UnitWaypointBehavior2_BuildingSteeringVisitor.buildingChase(allbinaryLayer, cellPosition);
                    if (clear) {
                        jtemp31 = this.getList();
                        jtemp31.clear();
                        this.positionList.clear();
                        jtemp32 = NullUtil_getInstance();
                        { JObject jreturnValue = jtemp32.NULL_OBJECT; JR_pop(&jtry1); return jreturnValue; }
                    }
                    jtemp33 = BooleanFactory_getInstance();
                    { JObject jreturnValue = jtemp33.FALSE; JR_pop(&jtry1); return jreturnValue; }
                }
                jtemp34 = NullUtil_getInstance();
                { JObject jreturnValue = jtemp34.NULL_OBJECT; JR_pop(&jtry1); return jreturnValue; }
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, JR_lit("visit"), e);
                jtemp35 = NullUtil_getInstance();
                return jtemp35.NULL_OBJECT;
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
   }
   virtual BasicArrayList getPositionList()
   {
            return this.positionList;
   }
};


void UnitWaypointBehavior2_BuildingSteeringVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


