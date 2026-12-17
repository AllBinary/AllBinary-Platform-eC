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
import "IndexedAnimation"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"
import "GL"

public class SimultaneousCompoundIndexAnimation : IndexedAnimation
{
public:
   IndexedAnimation * animationInterfaceArray;
   SimultaneousCompoundIndexAnimation jinit_SimultaneousCompoundIndexAnimation_2(IndexedAnimation * animationInterfaceArray, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
      }
      return this;
   }
   virtual void setFrame(int frameIndex)
   {
      IndexedAnimation jtemp1;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp1 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp1.setFrame(frameIndex);
        } }
   }
   virtual int getFrame()
   {
      IndexedAnimation jtemp3;
        jtemp3 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp3.getFrame();
   }
   virtual int getAnimationSize()
   {
      IndexedAnimation jtemp4;
        jtemp4 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp4.getAnimationSize();
   }
   virtual int getSize()
   {
      IndexedAnimation jtemp5;
        jtemp5 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp5.getSize();
   }
   virtual void previousFrame()
   {
      IndexedAnimation jtemp6;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp6 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp6.previousFrame();
        } }
   }
   virtual void nextFrame()
   {
      IndexedAnimation jtemp8;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp8 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp8.nextFrame();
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
      IndexedAnimation jtemp10;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp10 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp10.paintXY(graphics, x, y);
        } }
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
      IndexedAnimation jtemp12;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp12 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp12.paintThreedXYZ(graphics, x, y, z);
        } }
   }
   virtual void set_(JObject gl)
   {
      IndexedAnimation jtemp14;
        
        { int index; for (index = JR_len(this.animationInterfaceArray); --index >= 0; ) {
            jtemp14 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp14.set_(gl);
        } }
   }
   virtual IndexedAnimation * getAnimationInterfaceArray()
   {
        return this.animationInterfaceArray;
   }
   virtual void setAnimationInterfaceArray(IndexedAnimation * animationInterfaceArray)
   {
        this.animationInterfaceArray = animationInterfaceArray;
   }
};


void SimultaneousCompoundIndexAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


