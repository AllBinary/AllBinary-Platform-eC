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
// package org.allbinary.game.ai.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AngleInfo"
import "Canvas"
import "AngleIncrementInfo"
import "DirectionFactory"
import "Direction"

public class BasicDirectionAIHelper : JObject
{
public:
   JString name;
   AngleInfo angleInfo;
   BasicDirectionAIHelper jinit_BasicDirectionAIHelper_2(JString name, AngleInfo angleInfo)
   {
      jinit_JObject_0();
      {
        this.name = name;
        this.angleInfo = angleInfo;
      }
      return this;
   }
   int turnAI(int frame)
   {
      AngleIncrementInfo jtemp1;
        int keyDirection;
        int directionAngle;
        short angle;
        int degrees;
        keyDirection = -1;
        jtemp1 = this.angleInfo.getAngleIncrementInfo();
        directionAngle = jtemp1.getFrameAngle(frame);
        angle = this.angleInfo.getAngle();
        degrees = ((directionAngle - ((int) angle)) < 0 ? -(directionAngle - ((int) angle)) : (directionAngle - ((int) angle)));
        if (degrees < 180) {
            if (((int) angle) > directionAngle) {
                keyDirection = (Canvas_jclinit(), Canvas_LEFT);
            } else if (((int) angle) < directionAngle) {
                keyDirection = (Canvas_jclinit(), Canvas_RIGHT);
            }
        } else {
            if (((int) angle) > directionAngle) {
                keyDirection = (Canvas_jclinit(), Canvas_RIGHT);
            } else if (((int) angle) < directionAngle) {
                keyDirection = (Canvas_jclinit(), Canvas_LEFT);
            }
        }
        return keyDirection;
   }
   int getAIKeyPressed(Integer frame)
   {
      AngleIncrementInfo jtemp2;
        short angle;
        jtemp2 = this.angleInfo.getAngleIncrementInfo();
        angle = ((short) jtemp2.getFrameAngle(frame.intValue()));
        if (this.angleInfo.getAngle() != angle) {
            return this.turnAI(frame.intValue());
        } else {
            return (Canvas_jclinit(), Canvas_UP);
        }
   }
   virtual int getAIKeyPressedFromDirection(Direction geographicMapDirectionData)
   {
        int keyDirection;
        AngleIncrementInfo angleIncrementInfo;
        DirectionFactory directionFactory;
        keyDirection = -1;
        angleIncrementInfo = this.angleInfo.getAngleIncrementInfo();
        directionFactory = DirectionFactory_getInstance();
        if (geographicMapDirectionData == directionFactory.DOWN) {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.DOWN_FRAME);
        } else if (geographicMapDirectionData == directionFactory.UP) {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.UP_FRAME);
        } else if (geographicMapDirectionData == directionFactory.LEFT) {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.LEFT_FRAME);
        } else if (geographicMapDirectionData == directionFactory.RIGHT) {
            keyDirection = this.getAIKeyPressed(angleIncrementInfo.RIGHT_FRAME);
        }
        return keyDirection;
   }
   virtual AngleInfo getAngleInfoP()
   {
        return this.angleInfo;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void BasicDirectionAIHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


