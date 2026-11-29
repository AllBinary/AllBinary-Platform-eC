/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.ag.ai.scroller
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasePatrolAI"
import "TrackingEventListenerInterface"
import "BasicArrayList"
import "TrackingEventHandler"
import "BasicArrayListD"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "Direction"
import "DirectionFactory"
import "Canvas"
import "AllBinaryLayerManager"
import "TrackingEvent"
import "LayerInterface"
import "DirectionCompositeInterface"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"

public class PacePatrolAI : BasePatrolAI
{
public:
   BasicArrayList trackingList;
   int firingDistance;
   bool isFollowLimitedByTerrain;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TrackingEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || BasePatrolAI::jimplements(jname);
   }

   void jfields_PacePatrolAI()
   {
    this.isFollowLimitedByTerrain = false;
   }
   PacePatrolAI jinit_PacePatrolAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      TrackingEventHandler jtemp1;
      {
        jinit_BasePatrolAI_3(hashtable, ownerLayerInterface, gameInput);
        jfields_PacePatrolAI();
        jtemp1 = TrackingEventHandler_getInstance();
        jtemp1.addListenerInterface(this);
        this.trackingList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        Direction direction;
        DirectionFactory directionFactory;
        this.update();
        direction = this.setFiringDirectionForTargetIfInRange();
        directionFactory = DirectionFactory_getInstance();
        if (direction == directionFactory.LEFT) {
            if (this.lastKeyDirection != this.keyDirection || !this.isFollowLimitedByTerrain) {
                BasePatrolAI::processKeyAI((Canvas_jclinit(), Canvas_LEFT));
            }
            this.keyDirection = (Canvas_jclinit(), Canvas_LEFT);
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
            BasePatrolAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM1));
        } else if (direction == directionFactory.RIGHT) {
            if (this.lastKeyDirection != this.keyDirection || !this.isFollowLimitedByTerrain) {
                BasePatrolAI::processKeyAI((Canvas_jclinit(), Canvas_RIGHT));
            }
            this.keyDirection = (Canvas_jclinit(), Canvas_RIGHT);
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
            BasePatrolAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM1));
        } else {
            BasePatrolAI::processKeyAI(this.keyDirection);
        }
   }
   Direction setFiringDirectionForTargetIfInRange()
   {
        DirectionFactory directionFactory;
        AllBinaryLayer ownerLayerInterface;
        Direction direction;
        TrackingEvent lastTrackingEvent;
        JObject lastTrackingLayerInterface;
        JObject directionCompositeInterface;
        int size;
        directionFactory = DirectionFactory_getInstance();
        ownerLayerInterface = this.getOwnerLayerInterface();
        direction = directionFactory.NOT_BORDERED_WITH;
        lastTrackingEvent = null;
        lastTrackingLayerInterface = null;
        directionCompositeInterface = null;
        size = this.trackingList.size();
        { int index; for (index = 0; index < size; index++) {
            int x;
            int y;
            int yDistance;
            int xDistance;
            int absXDistance;
            int absYDistance;
            lastTrackingEvent = ((TrackingEvent)(this.trackingList.get_(0)));
            lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface();
            x = ((int (*)(void *))JR_method(lastTrackingLayerInterface, "getXP"))(lastTrackingLayerInterface);
            y = ((int (*)(void *))JR_method(lastTrackingLayerInterface, "getYP"))(lastTrackingLayerInterface);
            yDistance = ownerLayerInterface.getYP() - y - ownerLayerInterface.getHeight();
            xDistance = ownerLayerInterface.getXP() - x - ownerLayerInterface.getWidth();
            absXDistance = ((xDistance) < 0 ? -(xDistance) : (xDistance));
            absYDistance = ((yDistance) < 0 ? -(yDistance) : (yDistance));
            if (absYDistance <= 100) {
                if (absXDistance < this.getFiringDistance() / 2) {
                    directionCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
                    if (xDistance < 0 && ((Direction)((void * (*)(void *))JR_method(directionCompositeInterface, "getDirection"))(directionCompositeInterface)) == directionFactory.RIGHT) {
                        direction = directionFactory.RIGHT;
                    } else if (xDistance > 0 && ((Direction)((void * (*)(void *))JR_method(directionCompositeInterface, "getDirection"))(directionCompositeInterface)) == directionFactory.LEFT) {
                        direction = directionFactory.LEFT;
                    }
                }
            }
        } }
        return direction;
   }
   virtual void disable()
   {
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp2;
        jtemp2 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp2.PERFORMANCE_MESSAGE, this);
   }
   virtual void onMovement(TrackingEvent trackingEvent)
   {
        this.trackingList.clear();
        this.trackingList.add(trackingEvent);
   }
   virtual int getFiringDistance()
   {
        return this.firingDistance;
   }
   virtual void setFiringDistance(int firingDistance)
   {
        this.firingDistance = firingDistance;
   }
};


void PacePatrolAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


