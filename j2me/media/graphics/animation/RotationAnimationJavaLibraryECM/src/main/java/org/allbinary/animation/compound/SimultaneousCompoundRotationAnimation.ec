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
import "AngleInfo"
import "AngleFactory"
import "CircularIndexUtil"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"
import "Direction"
import "MathAngle"
import "GL"

public class SimultaneousCompoundRotationAnimation : RotationAnimation
{
public:
   RotationAnimation * animationInterfaceArray;
   SimultaneousCompoundRotationAnimation jinit_SimultaneousCompoundRotationAnimation_2(RotationAnimation * animationInterfaceArray, AnimationBehavior animationBehavior)
   {
      AngleFactory jtemp1;
      {
        jtemp1 = AngleFactory_getInstance();
        jinit_RotationAnimation_3(AngleInfo_getInstance1(jtemp1.QUARTER_TOTAL_ANGLE), CircularIndexUtil_createInstance(4), animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
      }
      return this;
   }
   virtual void setFrame(int frameIndex)
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].setFrame(frameIndex);
        } }
   }
   virtual int getFrame()
   {
        return this.animationInterfaceArray[0].getFrame();
   }
   virtual int getAnimationSize()
   {
        return this.animationInterfaceArray[0].getAnimationSize();
   }
   virtual int getSize()
   {
        return this.animationInterfaceArray[0].getSize();
   }
   virtual void previousFrame()
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].previousFrame();
        } }
   }
   virtual void nextFrame()
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        } }
   }
   virtual void previousRotation()
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].previousRotation();
        } }
   }
   virtual void nextRotation()
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].nextRotation();
        } }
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
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        } }
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        } }
   }
   virtual void setFrameByDirection(Direction direction)
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].setFrameByDirection(direction);
        } }
   }
   virtual void setFrameToAngle(MathAngle angle)
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].setFrameToAngle(angle);
        } }
   }
   virtual void adjustFrameToAngle(MathAngle newAngle)
   {
        this.adjustFrame(newAngle.getValue());
   }
   virtual void adjustFrame(short angle)
   {
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].adjustFrame(angle);
        } }
   }
   virtual AngleInfo getAngleInfoP()
   {
        return this.animationInterfaceArray[0].getAngleInfoP();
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
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            this.animationInterfaceArray[index].set_(gl);
        } }
   }
};


void SimultaneousCompoundRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


