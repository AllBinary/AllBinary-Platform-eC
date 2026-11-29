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
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].setFrame(index);
   }
   virtual int getFrame()
   {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getFrame();
   }
   virtual int getAnimationSize()
   {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getAnimationSize();
   }
   virtual int getSize()
   {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getSize();
   }
   virtual void previousFrame()
   {
        this.circularIndexUtil.previous();
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].previousFrame();
   }
   virtual void nextFrame()
   {
        this.circularIndexUtil.next();
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].nextFrame();
   }
   virtual void previousRotation()
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].previousRotation();
   }
   virtual void nextRotation()
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].nextRotation();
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
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintXY(graphics, x, y);
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintThreedXYZ(graphics, x, y, z);
   }
   virtual IndexedAnimation getCurrentAnimation()
   {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()];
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
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].setFrameByDirection(direction);
   }
   virtual void setFrameToAngle(MathAngle angle)
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].setFrameToAngle(angle);
   }
   virtual void adjustFrameToAngle(MathAngle newAngle)
   {
        this.adjustFrame(newAngle.getValue());
   }
   virtual void adjustFrame(short angle)
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].adjustFrame(angle);
   }
   virtual AngleInfo getAngleInfoP()
   {
        return this.animationInterfaceArray[this.circularIndexUtil.getIndex()].getAngleInfoP();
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
      int jtemp2;
        index--; jtemp2 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp2 >= 0; ) {
            this.animationInterfaceArray[index].set_(gl);
        } }
   }
};


void AutoCompoundRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


