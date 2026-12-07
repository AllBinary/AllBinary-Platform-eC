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
import "BasicAI"
import "SmallIntegerSingletonFactory"
import "Canvas"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "VelocityInterfaceCompositeInterface"
import "BasicVelocityProperties"
import "MathUtil"

public class BasePatrolAI : BasicAI
{
public:
   Integer maxDistance;
   int currentDistance;
   int xTotalDistance;
   int lastKeyDirection;
   int keyDirection;

   void jfields_BasePatrolAI()
   {
    this.lastKeyDirection = (Canvas_jclinit(), Canvas_RIGHT);
    this.keyDirection = (Canvas_jclinit(), Canvas_RIGHT);
   }
   BasePatrolAI jinit_BasePatrolAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_BasePatrolAI();
        this.maxDistance = ((Integer)(hashtable.get_((BasePatrolAI_jclinit(), BasePatrolAI_MAX_DISTANCE))));
        this.currentDistance = this.maxDistance.intValue();
      }
      return this;
   }
   virtual void update()
   {
        this.updateTotalDistance();
        this.changeDirectionIfReachedPacingAreaMax();
   }
   void updateTotalDistance()
   {
      BasicDecimal jtemp5;
        JObject velocityInterfaceCompositeInterface;
        BasicVelocityProperties velocityProperties;
        velocityInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        velocityProperties = ((BasicVelocityProperties)((void * (*)(void *))JR_method(velocityInterfaceCompositeInterface, "getVelocityProperties"))(velocityInterfaceCompositeInterface));
        jtemp5 = velocityProperties.getVelocityXBasicDecimalP();
        this.xTotalDistance += jtemp5.getScaled();
   }
   void changeDirectionIfReachedPacingAreaMax()
   {
        MathUtil mathUtil;
        int totalDistance;
        mathUtil = MathUtil_getInstance();
        totalDistance = mathUtil.abs(this.xTotalDistance);
        if (totalDistance > this.currentDistance) {
            this.nextDirection();
        }
   }
   virtual void nextDirection()
   {
        if (this.lastKeyDirection == (Canvas_jclinit(), Canvas_LEFT)) {
            this.keyDirection = (Canvas_jclinit(), Canvas_RIGHT);
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        } else if (this.lastKeyDirection == (Canvas_jclinit(), Canvas_RIGHT)) {
            this.keyDirection = (Canvas_jclinit(), Canvas_LEFT);
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        }
   }
   virtual void disable()
   {
   }
};

Integer BasePatrolAI_MAX_DISTANCE;
Integer BasePatrolAI_DIRECTION_ARRAY;
Integer BasePatrolAI_FIRING_DISTANCE;
Integer BasePatrolAI_SPEED;

void BasePatrolAI_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
      SmallIntegerSingletonFactory jtemp2;
      SmallIntegerSingletonFactory jtemp3;
      SmallIntegerSingletonFactory jtemp4;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   BasePatrolAI_MAX_DISTANCE = jtemp1.getAt(2);
   jtemp2 = SmallIntegerSingletonFactory_getInstance();
    
   BasePatrolAI_DIRECTION_ARRAY = jtemp2.getAt(3);
   jtemp3 = SmallIntegerSingletonFactory_getInstance();
    
   BasePatrolAI_FIRING_DISTANCE = jtemp3.getAt(4);
   jtemp4 = SmallIntegerSingletonFactory_getInstance();
    
   BasePatrolAI_SPEED = jtemp4.getAt(5);
}


