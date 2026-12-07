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
import "WaypointBehaviorBase"
import "WaypointEventListenerInterface"
import "CommonSeps"
import "UnitWaypointStrings"
import "SensorActionFactory"
import "SensorAction"
import "TimeDelayHelper"
import "GeographicMapCellHistory"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "CollidableDestroyableDamageableLayer"
import "BasicArrayList"
import "UnitLayer"
import "BasicArrayListUtil"
import "BasicArrayListD"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "AdvancedRTSGameLayer"
import "RTSLayerEvent"
import "PrimaryWaypointHelper"
import "BasicColorFactory"
import "AllBinaryLayer"
import "BuildingLayer"
import "StringMaker"
import "StringUtil"

public class UnitWaypointBehavior : WaypointBehaviorBase
{
public:
   CommonSeps commonSeps;
   UnitWaypointStrings unitWaypointStrings;
   int longWeaponRange;
   SensorAction sensorAction;
   TimeDelayHelper completeTimeDelayHelper;
   GeographicMapCellHistory currentGeographicMapCellHistoryP;
   GeographicMapCellPosition lastPathGeographicMapCellPosition;
   GeographicMapCellPosition currentPathGeographicMapCellPosition;
   CollidableDestroyableDamageableLayer FAKE_WAYPOINT_LAYER;
   BasicArrayList targetList;
   BasicArrayList possibleTargetList;
   UnitLayer associatedAdvancedRTSGameLayer;
   bool moving;
   bool movingFromStopped;
   BasicArrayList waypointPathsListP;
   int currentTargetDistance;
   CollidableDestroyableDamageableLayer currentTargetLayerInterfaceP;
   bool trackingWaypoint;
   TimeDelayHelper repeatedToLong;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "WaypointEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || WaypointBehaviorBase::jimplements(jname);
   }

   void jfields_UnitWaypointBehavior()
   {
      SensorActionFactory jtemp1;
      BasicArrayListUtil jtemp2;
    this.commonSeps = CommonSeps_getInstance();
    this.unitWaypointStrings = UnitWaypointStrings_getInstance();
    this.longWeaponRange = 0;
    jtemp1 = SensorActionFactory_getInstance();
    this.sensorAction = jtemp1.ATTACK;
    this.lastPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.currentPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
    this.moving = false;
    this.movingFromStopped = false;
    jtemp2 = BasicArrayListUtil_getInstance();
    this.waypointPathsListP = jtemp2.getImmutableInstance();
    this.currentTargetDistance = Integer_MAX_VALUE;
    this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer_getNullInstance();
    this.repeatedToLong = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(22000);
   }
   UnitWaypointBehavior jinit_UnitWaypointBehavior_2(UnitLayer associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint)
   {
      BasicArrayListUtil jtemp3;
      jinit_WaypointBehaviorBase_0();
      jfields_UnitWaypointBehavior();
      {
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(30000);
        this.targetList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.possibleTargetList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp3 = BasicArrayListUtil_getInstance();
        this.setWaypointPathsList(jtemp3.getImmutableInstance());
        this.currentGeographicMapCellHistoryP = (GeographicMapCellHistory { }).jinit_GeographicMapCellHistory_0();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
      }
      return this;
   }
   virtual void initRange(int weaponRange)
   {
        this.longWeaponRange = weaponRange / 2;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp4;
        jtemp4 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp4.PERFORMANCE_MESSAGE, this);
   }
   virtual void onWaypointEvent(RTSLayerEvent event)
   {
        AdvancedRTSGameLayer advancedRTSGameLayer;
        advancedRTSGameLayer = ((AdvancedRTSGameLayer)(event.getRtsLayer()));
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
   }
   virtual void addWaypointFromUser(AdvancedRTSGameLayer advancedRTSGameLayer)
   {
   }
   void addWaypointFromBuilding(AdvancedRTSGameLayer advancedRTSGameLayer)
   {
      PrimaryWaypointHelper jtemp5;
        jtemp5 = PrimaryWaypointHelper_getInstance();
        if (advancedRTSGameLayer == jtemp5.getWaypointLayer() || advancedRTSGameLayer.getParentLayer() == this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetList.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Trying to add a dead: ")), JR_ofObject(advancedRTSGameLayer))));
                }
                this.targetList.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList);
            }
        }
   }
   virtual bool isWaypointListEmptyOrOnlyTargets()
   {
        return false;
   }
   virtual bool insertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer)
   {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Trying to add a dead: ")), JR_ofObject(rtsLayer))));
            }
            this.targetList.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetList);
            return true;
        }
        return false;
   }
   virtual void move()
   {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
   }
   virtual void setRandomGeographicMapCellHistory(BasicArrayList pathsList)
   {
      BasicArrayListUtil jtemp6;
        int size;
        size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            BasicArrayList geographicMapCellPositionBasicArrayList;
            jtemp6 = BasicArrayListUtil_getInstance();
            geographicMapCellPositionBasicArrayList = ((BasicArrayList)(jtemp6.getRandom(pathsList)));
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
   }
   virtual void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
   {
      CaptionAnimationHelperBase jtemp7;
      BasicColorFactory jtemp8;
      TimeDelayHelper jtemp9;
        this.lastPathGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
            jtemp8 = BasicColorFactory_getInstance();
            jtemp7 = this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper();
            jtemp7.update(this.unitWaypointStrings.PATHING, jtemp8.GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        jtemp9 = this.getCompleteTimeDelayHelper();
        jtemp9.setStartTimeTNT();
   }
   virtual bool canInsertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer)
   {
        if (this.targetList.size() > 4) {
        } else if (this.targetList.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
   }
   virtual void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
   {
   }
   virtual void moveAwayFromBuilding(BuildingLayer buildingLayer)
   {
        GeographicMapCellPosition geographicMapCellPosition;
        BasicArrayList list;
        geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) {
                BasicArrayList pathsList;
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface(((CollidableDestroyableDamageableLayer)(this.FAKE_WAYPOINT_LAYER)));
                pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
   }
   virtual bool needToMove()
   {
      SensorActionFactory jtemp10;
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(this.associatedAdvancedRTSGameLayer, this);
        jtemp10 = SensorActionFactory_getInstance();
        if (this.isTrackingWaypoint() || this.sensorAction == jtemp10.EVADE || (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())) {
            this.repeatedToLong.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT()) {
            JString message;
            message = JR_concat(JR_ofString(JR_lit("Repeating too long: ")), JR_ofObject(this.getMovementLogicAsString()));
            ForcedLogUtil_log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
   }
   virtual JString getMovementLogicAsString()
   {
      StringUtil jtemp11;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("isTrackingWaypoint: "));
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append(JR_lit(" sensorAction: "));
        stringBuffer.append(this.sensorAction.name);
        stringBuffer.append(JR_lit(" getCurrentTargetLayerInterface: "));
        jtemp11 = StringUtil_getInstance();
        stringBuffer.append(jtemp11.toString1(this.currentTargetLayerInterfaceP));
        if (this.currentTargetLayerInterfaceP != CollidableDestroyableDamageableLayer_getNullInstance()) {
            stringBuffer.append(JR_lit(" Target Range: "));
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append(JR_lit(" >= "));
            stringBuffer.appendint(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight());
        }
        return stringBuffer.toString();
   }
   virtual bool isMovingFromStopped()
   {
        return this.movingFromStopped;
   }
   virtual void setMovingFromStopped(bool movingFromStopped)
   {
        this.movingFromStopped = movingFromStopped;
   }
   virtual void setWaypointPathsList(BasicArrayList waypointPathsList)
   {
        this.waypointPathsListP = waypointPathsList;
   }
   virtual BasicArrayList getWaypointPathsList()
   {
        return this.waypointPathsListP;
   }
   virtual bool isMoving()
   {
        return this.moving;
   }
   virtual void setMoving(bool moving)
   {
        this.moving = moving;
   }
   virtual bool isTrackingWaypoint()
   {
        return this.trackingWaypoint;
   }
   virtual BasicArrayList getPossibleTargetList()
   {
        return this.possibleTargetList;
   }
   virtual void setLastPathGeographicMapCellPosition(GeographicMapCellPosition lastPathGeographicMapCellPosition)
   {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getLastPathGeographicMapCellPosition()
   {
        return this.lastPathGeographicMapCellPosition;
   }
   virtual void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition currentPathGeographicMapCellPosition)
   {
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getCurrentPathGeographicMapCellPosition()
   {
        return this.currentPathGeographicMapCellPosition;
   }
   virtual void setSensorAction(SensorAction sensorAction)
   {
        this.sensorAction = sensorAction;
   }
   virtual SensorAction getSensorAction()
   {
        return this.sensorAction;
   }
   virtual void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer currentTargetLayerInterface)
   {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
   }
   virtual CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface()
   {
        return this.currentTargetLayerInterfaceP;
   }
   virtual void setCurrentTargetDistance(int currentTargetDistance)
   {
        this.currentTargetDistance = currentTargetDistance;
   }
   virtual int getCurrentTargetDistance()
   {
        return this.currentTargetDistance;
   }
   virtual TimeDelayHelper getCompleteTimeDelayHelper()
   {
        return this.completeTimeDelayHelper;
   }
   virtual GeographicMapCellHistory getCurrentGeographicMapCellHistory()
   {
        return this.currentGeographicMapCellHistoryP;
   }
   virtual void setTrackingWaypoint(bool trackingWaypoint)
   {
        this.trackingWaypoint = trackingWaypoint;
   }
};


void UnitWaypointBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


