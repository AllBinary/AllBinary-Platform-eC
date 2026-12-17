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
      RotationAnimation jtemp2;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp2 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp2.setFrame(frameIndex);
        } }
   }
   virtual int getFrame()
   {
      RotationAnimation jtemp4;
        jtemp4 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp4.getFrame();
   }
   virtual int getAnimationSize()
   {
      RotationAnimation jtemp5;
        jtemp5 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp5.getAnimationSize();
   }
   virtual int getSize()
   {
      RotationAnimation jtemp6;
        jtemp6 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp6.getSize();
   }
   virtual void previousFrame()
   {
      RotationAnimation jtemp7;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp7 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp7.previousFrame();
        } }
   }
   virtual void nextFrame()
   {
      RotationAnimation jtemp9;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp9 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp9.nextFrame();
        } }
   }
   virtual void previousRotation()
   {
      RotationAnimation jtemp11;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp11 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp11.previousRotation();
        } }
   }
   virtual void nextRotation()
   {
      RotationAnimation jtemp13;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp13 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp13.nextRotation();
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
      RotationAnimation jtemp15;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp15 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp15.paintXY(graphics, x, y);
        } }
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
      RotationAnimation jtemp17;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp17 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp17.paintThreedXYZ(graphics, x, y, z);
        } }
   }
   virtual void setFrameByDirection(Direction direction)
   {
      RotationAnimation jtemp19;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp19 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp19.setFrameByDirection(direction);
        } }
   }
   virtual void setFrameToAngle(MathAngle angle)
   {
      RotationAnimation jtemp21;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp21 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp21.setFrameToAngle(angle);
        } }
   }
   virtual void adjustFrameToAngle(MathAngle newAngle)
   {
        this.adjustFrame(newAngle.getValue());
   }
   virtual void adjustFrame(short angle)
   {
      RotationAnimation jtemp23;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp23 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp23.adjustFrame(angle);
        } }
   }
   virtual AngleInfo getAngleInfoP()
   {
      RotationAnimation jtemp25;
        jtemp25 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp25.getAngleInfoP();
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
      RotationAnimation jtemp26;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp26 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp26.set_(gl);
        } }
   }
};


void SimultaneousCompoundRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


