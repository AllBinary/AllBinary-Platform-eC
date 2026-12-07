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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IndexedAnimation"
import "RotationAnimationInterface"
import "FrameUtil"
import "DirectionUtil"
import "AngleInfo"
import "CircularIndexUtil"
import "AnimationBehavior"
import "MathAngle"
import "Direction"
import "StringMaker"

public class RotationAnimation : IndexedAnimation
{
public:
   FrameUtil frameUtil;
   DirectionUtil directionUtil;
   AngleInfo angleInfo;
   CircularIndexUtil circularIndexUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RotationAnimationInterface") || !strcmp(jname, "IndexedAnimationInterface") || !strcmp(jname, "DirectionalInterface") || !strcmp(jname, "SequentialAnimationInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "SequenceInterface") || !strcmp(jname, "LocationPaintableInterface") || IndexedAnimation::jimplements(jname);
   }

   void jfields_RotationAnimation()
   {
    this.frameUtil = FrameUtil_getInstance();
    this.directionUtil = DirectionUtil_getInstance();
   }
   RotationAnimation jinit_RotationAnimation_3(AngleInfo angleInfo, CircularIndexUtil circularIndexUtil, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        jfields_RotationAnimation();
        this.angleInfo = angleInfo;
        this.circularIndexUtil = circularIndexUtil;
      }
      return this;
   }
   virtual void nextRotationX()
   {
   }
   virtual void previousRotationX()
   {
   }
   virtual void nextRotation()
   {
        this.angleInfo.adjustAngle(this.circularIndexUtil.next());
   }
   virtual void previousRotation()
   {
        this.angleInfo.adjustAngle(this.circularIndexUtil.previous());
   }
   virtual void nextRotationZ()
   {
   }
   virtual void previousRotationZ()
   {
   }
   virtual void setFrame(int index)
   {
        int newFrame;
        this.circularIndexUtil.setIndex(index);
        newFrame = this.circularIndexUtil.getIndex();
        this.angleInfo.adjustAngle(newFrame);
   }
   virtual void setFrameByDirection(Direction direction)
   {
        MathAngle angle;
        angle = this.directionUtil.getFrameAngle(direction);
        this.adjustFrameToAngle(angle);
   }
   virtual void setFrameToAngle(MathAngle angle)
   {
        this.adjustFrameToAngle(angle);
   }
   virtual void adjustFrameToAngle(MathAngle angle)
   {
        this.adjustFrame(angle.getValue());
   }
   virtual void adjustFrame(short angle)
   {
      AngleIncrementInfo jtemp1;
        jtemp1 = this.angleInfo.getAngleIncrementInfo();
        this.setFrame(this.frameUtil.getFrameForAngle(angle, ((int) jtemp1.getAngleIncrement())));
   }
   virtual int getFrame()
   {
        return this.circularIndexUtil.getIndex();
   }
   virtual int getSize()
   {
        return this.circularIndexUtil.getSize();
   }
   virtual AngleInfo getAngleInfoP()
   {
        return this.angleInfo;
   }
   virtual JString toString()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        jtemp7 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = jtemp7.append(IndexedAnimation::toString());
        jtemp5 = jtemp6.append(JR_lit("circularIndexUtil: "));
        jtemp4 = jtemp5.append(this.circularIndexUtil.toString());
        jtemp3 = jtemp4.append(JR_lit("angleInfo: "));
        jtemp2 = jtemp3.append(this.angleInfo.toString());
        return jtemp2.toString();
   }
};


void RotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


