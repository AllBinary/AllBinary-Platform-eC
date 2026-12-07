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
import "ArtificialIntelligenceTransitionInterface"
import "CircularIndexUtil"
import "IndexedAnimation"
import "BasicVelocityProperties"
import "VelocityInterface"
import "RotationAnimationInterfaceCompositeInterface"
import "VelocityInterfaceCompositeInterface"
import "RotationAnimationInterface"
import "AngleIncrementInfo"
import "AllBinaryLayer"
import "GameInput"
import "DisplayInfoSingleton"
import "Canvas"
import "AllBinaryLayerManager"
import "ArtificialIntelligence"

public class HorizontaRotationManeuverAI : BasicAI
{
public:
   CircularIndexUtil circularIndexUtil;
   int currentSpeedDivisor;
   IndexedAnimation rotationAnimationInterface;
   BasicVelocityProperties baseVelocityInterface;
   JObject velocityInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceTransitionInterface") || BasicAI::jimplements(jname);
   }

   void jfields_HorizontaRotationManeuverAI()
   {
    this.circularIndexUtil = CircularIndexUtil_createInstanceAt(10, Integer_MAX_VALUE);
    this.currentSpeedDivisor = 5;
   }
   HorizontaRotationManeuverAI jinit_HorizontaRotationManeuverAI_2(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      AngleInfo jtemp1;
      {
        JObject rotationAnimationInterfaceCompositeInterface;
        JObject velocityInterfaceCompositeInterface;
        JObject rotationAnimationInterface;
        AngleIncrementInfo angleIncrementInfo;
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_HorizontaRotationManeuverAI();
        rotationAnimationInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        this.rotationAnimationInterface = ((RotationAnimation)((void * (*)(void *))JR_method(rotationAnimationInterfaceCompositeInterface, "getRotationAnimationInterface"))(rotationAnimationInterfaceCompositeInterface));
        velocityInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        this.baseVelocityInterface = ((BasicVelocityProperties)((void * (*)(void *))JR_method(velocityInterfaceCompositeInterface, "getVelocityProperties"))(velocityInterfaceCompositeInterface));
        this.velocityInterface = ((JObject)(this.baseVelocityInterface));
        rotationAnimationInterface = ((JObject)(this.rotationAnimationInterface));
        jtemp1 = ((AngleInfo)((void * (*)(void *))JR_method(rotationAnimationInterface, "getAngleInfoP"))(rotationAnimationInterface));
        angleIncrementInfo = jtemp1.getAngleIncrementInfo();
        ((void (*)(void *, int))JR_method(rotationAnimationInterfaceCompositeInterface, "setFrame"))(rotationAnimationInterfaceCompositeInterface, angleIncrementInfo.RIGHT_FRAME.intValue());
      }
      return this;
   }
   virtual void transition()
   {
      AngleInfo jtemp2;
        JObject rotationAnimationInterface;
        AngleIncrementInfo angleIncrementInfo;
        JObject rotationAnimationInterfaceCompositeInterface;
        AllBinaryLayer allbinaryLayer;
        rotationAnimationInterface = ((JObject)(this.rotationAnimationInterface));
        jtemp2 = ((AngleInfo)((void * (*)(void *))JR_method(rotationAnimationInterface, "getAngleInfoP"))(rotationAnimationInterface));
        angleIncrementInfo = jtemp2.getAngleIncrementInfo();
        rotationAnimationInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        ((void (*)(void *, int))JR_method(rotationAnimationInterfaceCompositeInterface, "setFrame"))(rotationAnimationInterfaceCompositeInterface, angleIncrementInfo.RIGHT_FRAME.intValue());
        allbinaryLayer = this.getOwnerLayerInterface();
        allbinaryLayer.setPosition(allbinaryLayer.getXP(), 1, allbinaryLayer.getZP());
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      AngleInfo jtemp3;
        JObject rotationAnimationInterface;
        AngleIncrementInfo angleIncrementInfo;
        int frame;
        AllBinaryLayer ownerLayerInterface;
        DisplayInfoSingleton displayInfo;
        int index;
        rotationAnimationInterface = (((JObject)(this.rotationAnimationInterface)));
        jtemp3 = ((AngleInfo)((void * (*)(void *))JR_method(rotationAnimationInterface, "getAngleInfoP"))(rotationAnimationInterface));
        angleIncrementInfo = jtemp3.getAngleIncrementInfo();
        frame = this.rotationAnimationInterface.getFrame();
        ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getXP() - ownerLayerInterface.getWidth() <= 0 && frame == angleIncrementInfo.LEFT_FRAME.intValue()) {
            this.reverse();
            this.drop();
        }
        displayInfo = DisplayInfoSingleton_getInstance();
        if (ownerLayerInterface.getX2() + ownerLayerInterface.getWidth() > displayInfo.getLastWidth() && frame == angleIncrementInfo.RIGHT_FRAME.intValue()) {
            this.reverse();
            this.accelerate();
            this.drop();
        }
        index = this.circularIndexUtil.getIndex();
        if (index % this.currentSpeedDivisor == 0 && index % 2 == 0) {
            BasicAI::processKeyAI((Canvas_jclinit(), Canvas_UP));
            ((void (*)(void *, int))JR_method(this.velocityInterface, "limitMaxXYVelocity"))(this.velocityInterface, ((int (*)(void *))JR_method(this.velocityInterface, "getMaxForwardVelocity"))(this.velocityInterface) / this.currentSpeedDivisor);
        }
        this.circularIndexUtil.next();
        if (frame == angleIncrementInfo.LEFT_FRAME.intValue()) {
            BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM0));
        } else if (frame == angleIncrementInfo.RIGHT_FRAME.intValue()) {
            BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_POUND));
        }
   }
   virtual void reverse()
   {
      AngleInfo jtemp4;
        JObject rotationAnimationInterface;
        AngleIncrementInfo angleIncrementInfo;
        int frame;
        rotationAnimationInterface = ((JObject)(this.rotationAnimationInterface));
        jtemp4 = ((AngleInfo)((void * (*)(void *))JR_method(rotationAnimationInterface, "getAngleInfoP"))(rotationAnimationInterface));
        angleIncrementInfo = jtemp4.getAngleIncrementInfo();
        frame = this.rotationAnimationInterface.getFrame();
        if (frame == angleIncrementInfo.LEFT_FRAME.intValue()) {
            JObject rotationAnimationInterfaceCompositeInterface;
            rotationAnimationInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
            ((void (*)(void *, int))JR_method(rotationAnimationInterfaceCompositeInterface, "setFrame"))(rotationAnimationInterfaceCompositeInterface, angleIncrementInfo.RIGHT_FRAME.intValue());
            this.baseVelocityInterface.zero();
        } else if (frame == angleIncrementInfo.RIGHT_FRAME.intValue()) {
            JObject rotationAnimationInterfaceCompositeInterface;
            rotationAnimationInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
            ((void (*)(void *, int))JR_method(rotationAnimationInterfaceCompositeInterface, "setFrame"))(rotationAnimationInterfaceCompositeInterface, angleIncrementInfo.LEFT_FRAME.intValue());
            this.baseVelocityInterface.zero();
        }
   }
   void accelerate()
   {
        if (this.currentSpeedDivisor > 1) {
            this.currentSpeedDivisor--;
        }
   }
   void drop()
   {
        DisplayInfoSingleton displayInfo;
        AllBinaryLayer ownerLayerInterface;
        int y;
        displayInfo = DisplayInfoSingleton_getInstance();
        ownerLayerInterface = this.getOwnerLayerInterface();
        y = ownerLayerInterface.getYP();
        if (ownerLayerInterface.getY2() + ownerLayerInterface.getHeight() > displayInfo.getLastHeight()) {
            y = 0;
        } else {
            y += ownerLayerInterface.getHeight() + 1;
        }
        ownerLayerInterface.setPosition(ownerLayerInterface.getXP(), y, ownerLayerInterface.getZP());
   }
   virtual int getId()
   {
        return (ArtificialIntelligence_jclinit(), ArtificialIntelligence_AI_ID);
   }
};


void HorizontaRotationManeuverAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


