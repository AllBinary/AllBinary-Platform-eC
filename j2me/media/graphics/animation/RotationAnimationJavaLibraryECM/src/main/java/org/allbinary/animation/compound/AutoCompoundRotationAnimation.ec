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
// package org.allbinary.animation.compound
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RotationAnimation"
import "CompoundAnimationInterface"
import "AngleInfo"
import "AngleFactory"
import "CircularIndexUtil"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"
import "IndexedAnimation"
import "Direction"
import "MathAngle"
import "GL"

public class AutoCompoundRotationAnimation : RotationAnimation
{
public:
   RotationAnimation * animationInterfaceArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompoundAnimationInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "LocationPaintableInterface") || RotationAnimation::jimplements(jname);
   }
   AutoCompoundRotationAnimation jinit_AutoCompoundRotationAnimation_2(RotationAnimation * animationInterfaceArray, AnimationBehavior animationBehavior)
   {
      AngleFactory jtemp1;
      {
        jtemp1 = AngleFactory_getInstance();
        jinit_RotationAnimation_3(AngleInfo_getInstance1(jtemp1.QUARTER_TOTAL_ANGLE), CircularIndexUtil_createInstance(4), animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
        this.circularIndexUtil = CircularIndexUtil_createInstance(JR_len(this.animationInterfaceArray));
      }
      return this;
   }
   virtual void setFrame(int index)
   {
      RotationAnimation jtemp2;
        jtemp2 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp2.setFrame(index);
   }
   virtual int getFrame()
   {
      RotationAnimation jtemp3;
        jtemp3 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        return jtemp3.getFrame();
   }
   virtual int getAnimationSize()
   {
      RotationAnimation jtemp4;
        jtemp4 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        return jtemp4.getAnimationSize();
   }
   virtual int getSize()
   {
      RotationAnimation jtemp5;
        jtemp5 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        return jtemp5.getSize();
   }
   virtual void previousFrame()
   {
      RotationAnimation jtemp6;
        this.circularIndexUtil.previous();
        jtemp6 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp6.previousFrame();
   }
   virtual void nextFrame()
   {
      RotationAnimation jtemp7;
        this.circularIndexUtil.next();
        jtemp7 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp7.nextFrame();
   }
   virtual void previousRotation()
   {
      RotationAnimation jtemp8;
        jtemp8 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp8.previousRotation();
   }
   virtual void nextRotation()
   {
      RotationAnimation jtemp9;
        jtemp9 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp9.nextRotation();
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      RotationAnimation jtemp10;
        jtemp10 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp10.paintXY(graphics, x, y);
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
      RotationAnimation jtemp11;
        jtemp11 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp11.paintThreedXYZ(graphics, x, y, z);
   }
   virtual IndexedAnimation getCurrentAnimation()
   {
        return this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
   }
   virtual void nextAnimation()
   {
        int frame;
        frame = this.getFrame();
        this.circularIndexUtil.next();
        this.setFrame(frame);
   }
   virtual void previousAnimation()
   {
        int frame;
        frame = this.getFrame();
        this.circularIndexUtil.previous();
        this.setFrame(frame);
   }
   virtual void setAnimation(int index)
   {
        int frame;
        frame = this.getFrame();
        this.circularIndexUtil.setIndex(index);
        this.setFrame(frame);
   }
   virtual void setFrameByDirection(Direction direction)
   {
      RotationAnimation jtemp12;
        jtemp12 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp12.setFrameByDirection(direction);
   }
   virtual void setFrameToAngle(MathAngle angle)
   {
      RotationAnimation jtemp13;
        jtemp13 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp13.setFrameToAngle(angle);
   }
   virtual void adjustFrameToAngle(MathAngle newAngle)
   {
        this.adjustFrame(newAngle.getValue());
   }
   virtual void adjustFrame(short angle)
   {
      RotationAnimation jtemp14;
        jtemp14 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        jtemp14.adjustFrame(angle);
   }
   virtual AngleInfo getAngleInfoP()
   {
      RotationAnimation jtemp15;
        jtemp15 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), this.circularIndexUtil.getIndex())];
        return jtemp15.getAngleInfoP();
   }
   virtual RotationAnimation * getAnimationInterfaceArray()
   {
        return this.animationInterfaceArray;
   }
   virtual void setAnimationInterfaceArray(RotationAnimation * animationInterfaceArray)
   {
        this.animationInterfaceArray = animationInterfaceArray;
   }
   virtual void set_(JObject gl)
   {
      RotationAnimation jtemp16;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp16 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp16.set_(gl);
        } }
   }
};


void AutoCompoundRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


