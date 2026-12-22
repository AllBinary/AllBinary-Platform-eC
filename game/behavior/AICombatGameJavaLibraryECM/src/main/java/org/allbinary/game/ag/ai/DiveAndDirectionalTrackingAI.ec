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
// package org.allbinary.game.ag.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicAI"
import "TrackingEventListenerInterface"
import "DestroyedEventListenerInterface"
import "MathUtil"
import "DirectionFactory"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "TimeDelayHelper"
import "BasicArrayListD"
import "BasicArrayList"
import "DirectionalInterface"
import "BasicVelocityProperties"
import "Canvas"
import "Direction"
import "AllBinaryLayer"
import "ArtificialIntelligenceInterface"
import "Visitor"
import "DirectionalCompositeInterface"
import "VelocityInterfaceCompositeInterface"
import "DestroyedEventHandler"
import "GameInput"
import "AllBinaryLayerManager"
import "TrackingEventHandler"
import "TrackingEvent"
import "Group"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "DestroyedEvent"
import "StringMaker"
import "StringUtil"

public class DiveAndDirectionalTrackingAI : BasicAI
{
public:
   MathUtil mathUtil;
   DirectionFactory directionFactory;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;
   TimeDelayHelper timeDelayHelper;
   BasicArrayList list;
   JObject directionalInterface;
   BasicVelocityProperties velocityInterface;
   int * directionToKeyMap;
   bool initialDropped;
   bool diveP;
   Direction directionOfTarget;
   int MIN_DISTANCE;
   AllBinaryLayer lastTrackingLayerInterface;
   JObject artificialIntelligenceInterface;
   Visitor aiVistor;
   Direction lastDirection;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TrackingEventListenerInterface") || !strcmp(jname, "DestroyedEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || BasicAI::jimplements(jname);
   }

   void jfields_DiveAndDirectionalTrackingAI()
   {
      DirectionFactory jtemp1;
    this.mathUtil = MathUtil_getInstance();
    this.directionFactory = DirectionFactory_getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(500);
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.directionToKeyMap = ((int *) JR_arrayOfInt(sizeof(int), 4, (Canvas_jclinit(), Canvas_LEFT), (Canvas_jclinit(), Canvas_DOWN), (Canvas_jclinit(), Canvas_UP), (Canvas_jclinit(), Canvas_RIGHT)));
    this.directionOfTarget = Direction_getInstance1(0);
    this.MIN_DISTANCE = 40;
    this.lastTrackingLayerInterface = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
    jtemp1 = DirectionFactory_getInstance();
    this.lastDirection = jtemp1.NO_DIRECTION;
   }
   DiveAndDirectionalTrackingAI jinit_DiveAndDirectionalTrackingAI_4(AllBinaryLayer ownerLayerInterface, JObject artificialIntelligenceInterface, GameInput gameInput, Visitor visitor)
   {
      DestroyedEventHandler jtemp2;
      {
        JObject directionalCompositeInterface;
        JObject velocityInterfaceCompositeInterface;
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_DiveAndDirectionalTrackingAI();
        this.aiVistor = visitor;
        this.artificialIntelligenceInterface = artificialIntelligenceInterface;
        directionalCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        this.directionalInterface = ((JObject)((void * (*)(void *))JR_method(directionalCompositeInterface, "getDirectionalInterface"))(directionalCompositeInterface));
        velocityInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        this.velocityInterface = ((BasicVelocityProperties)((void * (*)(void *))JR_method(velocityInterfaceCompositeInterface, "getVelocityProperties"))(velocityInterfaceCompositeInterface));
        jtemp2 = DestroyedEventHandler_getInstance();
        jtemp2.addListenerInterface(this);
        this.init();
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        if (this.isBeyondTarget()) {
            this.init();
            this.velocityInterface.zero();
        }
        if (!this.diveP) {
            this.target(allBinaryLayerManager);
        } else {
            this.dive();
            this.attack();
        }
        this.list.clear();
   }
   void init()
   {
      DirectionFactory jtemp3;
      TrackingEventHandler jtemp4;
        this.diveP = 0;
        jtemp3 = DirectionFactory_getInstance();
        this.directionOfTarget = jtemp3.NOT_BORDERED_WITH;
        jtemp4 = TrackingEventHandler_getInstance();
        jtemp4.addListenerInterface(this);
   }
   void target(AllBinaryLayerManager allBinaryLayerManager)
   {
        TrackingEvent lastTrackingEvent;
        AllBinaryLayer layerInterface;
        AllBinaryLayer ownerLayerInterface;
        Group * groupArray;
        Group * ownerGroupArray;
        int x;
        int y;
        int yDistance;
        int xDistance;
        DirectionFactory directionFactory;
        if (this.list.size() == 0) {
            return;
        }
        lastTrackingEvent = ((TrackingEvent)(this.list.removeAt(0)));
        this.lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface();
        layerInterface = this.lastTrackingLayerInterface;
        ownerLayerInterface = this.getOwnerLayerInterface();
        groupArray = (void *)(layerInterface.getGroupInterface());
        ownerGroupArray = (void *)(ownerLayerInterface.getGroupInterface());
        if (groupArray == ownerGroupArray) {
            return;
        }
        x = this.lastTrackingLayerInterface.getXP();
        y = this.lastTrackingLayerInterface.getYP();
        yDistance = ownerLayerInterface.getYP() - y - ownerLayerInterface.getHeight();
        xDistance = ownerLayerInterface.getXP() - x - ownerLayerInterface.getWidth();
        directionFactory = DirectionFactory_getInstance();
        if (this.mathUtil.abs(yDistance) > this.mathUtil.abs(xDistance)) {
            if (yDistance > this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.UP;
            } else if (yDistance < -this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.DOWN;
            }
        } else {
            if (xDistance > this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.LEFT;
            } else if (xDistance < -this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.RIGHT;
            }
        }
        if (!this.initialDropped && this.directionOfTarget != directionFactory.NOT_BORDERED_WITH) {
            this.drop();
        }
        if (this.initialDropped) {
            if (this.directionOfTarget == directionFactory.UP || this.directionOfTarget == directionFactory.DOWN) {
                this.verticalTargeting(x);
            } else if (this.directionOfTarget == directionFactory.LEFT || this.directionOfTarget == directionFactory.RIGHT) {
                this.horizontalTargeting(y);
            } else {
                ((void (*)(void *, void *))JR_method(this.artificialIntelligenceInterface, "processAI"))(this.artificialIntelligenceInterface, allBinaryLayerManager);
            }
        }
   }
   void verticalTargeting(int x)
   {
        AllBinaryLayer ownerLayerInterface;
        ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getXP() < x) {
            this.moveRight();
        }
        if (ownerLayerInterface.getXP() > x) {
            this.moveLeft();
        }
        if (ownerLayerInterface.getXP() > x - 3 && ownerLayerInterface.getXP() < x + 3) {
            this.setDive();
        }
   }
   void horizontalTargeting(int y)
   {
        AllBinaryLayer ownerLayerInterface;
        ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getYP() < y) {
            this.moveDown();
        }
        if (ownerLayerInterface.getYP() > y) {
            this.moveUp();
        }
        if (ownerLayerInterface.getYP() > y - 3 && ownerLayerInterface.getYP() < y + 3) {
            this.setDive();
        }
   }
   void setDive()
   {
      TrackingEventHandler jtemp5;
        this.diveP = 1;
        this.velocityInterface.zero();
        jtemp5 = TrackingEventHandler_getInstance();
        jtemp5.removeListener(this);
   }
   void moveRight()
   {
        this.setLastDirection(this.directionFactory.RIGHT);
        ((void (*)(void *, void *))JR_method(this.directionalInterface, "setFrameByDirection"))(this.directionalInterface, this.lastDirection);
        this.aiVistor.visit(this);
   }
   void moveLeft()
   {
        this.setLastDirection(this.directionFactory.LEFT);
        ((void (*)(void *, void *))JR_method(this.directionalInterface, "setFrameByDirection"))(this.directionalInterface, this.lastDirection);
        this.aiVistor.visit(this);
   }
   void moveDown()
   {
        this.setLastDirection(this.directionFactory.DOWN);
        ((void (*)(void *, void *))JR_method(this.directionalInterface, "setFrameByDirection"))(this.directionalInterface, this.lastDirection);
        this.aiVistor.visit(this);
   }
   void moveUp()
   {
        this.setLastDirection(this.directionFactory.UP);
        ((void (*)(void *, void *))JR_method(this.directionalInterface, "setFrameByDirection"))(this.directionalInterface, this.lastDirection);
        this.aiVistor.visit(this);
   }
   void dive()
   {
        ((void (*)(void *, void *))JR_method(this.directionalInterface, "setFrameByDirection"))(this.directionalInterface, this.directionOfTarget);
        this.aiVistor.visit(this);
   }
   void attack()
   {
        BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM1));
   }
   void drop()
   {
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            this.initialDropped = 1;
            this.aiVistor.visit(this);
        }
   }
   bool isBeyondTarget()
   {
      AllBinaryLayer jtemp6;
      AllBinaryLayer jtemp7;
      AllBinaryLayer jtemp8;
      AllBinaryLayer jtemp9;
        if (this.directionOfTarget == this.directionFactory.DOWN) {
            jtemp9 = this.getOwnerLayerInterface();
            if (jtemp9.getYP() > this.lastTrackingLayerInterface.getYP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else if (this.directionOfTarget == this.directionFactory.UP) {
            jtemp8 = this.getOwnerLayerInterface();
            if (jtemp8.getYP() < this.lastTrackingLayerInterface.getYP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else if (this.directionOfTarget == this.directionFactory.RIGHT) {
            jtemp7 = this.getOwnerLayerInterface();
            if (jtemp7.getXP() > this.lastTrackingLayerInterface.getXP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else if (this.directionOfTarget == this.directionFactory.LEFT) {
            jtemp6 = this.getOwnerLayerInterface();
            if (jtemp6.getXP() < this.lastTrackingLayerInterface.getXP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp10;
        jtemp10 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp10.PERFORMANCE_MESSAGE, this);
   }
   virtual void onMovement(TrackingEvent trackingEvent)
   {
        this.list.add(trackingEvent);
   }
   virtual void onDestroyed(DestroyedEvent destroyedEvent)
   {
      TrackingEventHandler jtemp11;
      DestroyedEventHandler jtemp12;
        if (this.getOwnerLayerInterface() == destroyedEvent.getLayerInterface()) {
            jtemp11 = TrackingEventHandler_getInstance();
            jtemp11.removeListener(this);
            jtemp12 = DestroyedEventHandler_getInstance();
            jtemp12.removeListener(this);
            this.list.clear();
        }
   }
   virtual void setLastDirection(Direction lastDirection)
   {
      Direction jtemp13;
        int value;
        this.lastDirection = lastDirection;
        jtemp13 = this.getLastDirection();
        value = jtemp13.getValue();
        if (value < 4) {
            BasicAI::setLastKey(this.directionToKeyMap[JR_index((void *)(this.directionToKeyMap), value)]);
        }
   }
   virtual void setLastKey(int lastKey)
   {
      DirectionFactory jtemp14;
      DirectionFactory jtemp15;
      DirectionFactory jtemp16;
      DirectionFactory jtemp17;
        BasicAI::setLastKey(lastKey);
        if (this.getLastKey() == (Canvas_jclinit(), Canvas_LEFT)) {
            jtemp17 = DirectionFactory_getInstance();
            this.lastDirection = jtemp17.LEFT;
        } else if (this.getLastKey() == (Canvas_jclinit(), Canvas_DOWN)) {
            jtemp16 = DirectionFactory_getInstance();
            this.lastDirection = jtemp16.DOWN;
        } else if (this.getLastKey() == (Canvas_jclinit(), Canvas_UP)) {
            jtemp15 = DirectionFactory_getInstance();
            this.lastDirection = jtemp15.UP;
        } else if (this.getLastKey() == (Canvas_jclinit(), Canvas_RIGHT)) {
            jtemp14 = DirectionFactory_getInstance();
            this.lastDirection = jtemp14.RIGHT;
        }
   }
   virtual Direction getLastDirection()
   {
        return this.lastDirection;
   }
   virtual JString toString()
   {
      StringUtil jtemp18;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(BasicAI::toString());
        stringBuffer.append(JR_lit(" LastDirection: "));
        jtemp18 = StringUtil_getInstance();
        stringBuffer.append(jtemp18.toString1(this.getLastDirection()));
        return stringBuffer.toString();
   }
};


void DiveAndDirectionalTrackingAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


