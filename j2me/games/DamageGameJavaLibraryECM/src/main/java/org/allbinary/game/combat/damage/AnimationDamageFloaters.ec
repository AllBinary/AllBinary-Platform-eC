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
// package org.allbinary.game.combat.damage
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DamageFloaters"
import "LogUtil"
import "AllBinaryLayer"
import "IndexedAnimation"
import "CircularIndexUtil"
import "ViewPositionBase"
import "CommonStrings"
import "CanvasStrings"
import "Graphics"

public class AnimationDamageFloaters : DamageFloaters
{
public:
   LogUtil logUtil;
   AllBinaryLayer layerInterface;
   IndexedAnimation * animationInterfaceArray;
   CircularIndexUtil circularIndexUtil;
   int dx;
   int dy;

   void jfields_AnimationDamageFloaters()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AnimationDamageFloaters jinit_AnimationDamageFloaters_4(AllBinaryLayer layerInterface, IndexedAnimation * animationInterfaceArray, int dx, int dy)
   {
      IndexedAnimation jtemp1;
      IndexedAnimation jtemp2;
      jinit_DamageFloaters_0();
      jfields_AnimationDamageFloaters();
      {
        this.animationInterfaceArray = animationInterfaceArray;
        { int index; for (index = JR_len(this.animationInterfaceArray) - 1; index >= 0; index--) {
            jtemp2 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp1 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp1.setFrame(jtemp2.getSize() - 1);
        } }
        this.layerInterface = layerInterface;
        this.circularIndexUtil = CircularIndexUtil_createInstance(JR_len(this.animationInterfaceArray));
        this.dx = dx;
        this.dy = dy;
      }
      return this;
   }
   virtual void add(int damage)
   {
      IndexedAnimation jtemp3;
        int i;
        i = this.circularIndexUtil.getIndex();
        jtemp3 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), i)];
        jtemp3.setFrame(0);
        this.circularIndexUtil.next();
   }
   virtual void paint(Graphics graphics)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ViewPositionBase viewPosition;
            int x;
            int y;
            viewPosition = this.layerInterface.getViewPosition();
            x = viewPosition.getX();
            y = viewPosition.getY();
            { int index; for (index = 0; index < JR_len(this.animationInterfaceArray); index++) {
                IndexedAnimation animationInterface;
                animationInterface = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
                if (animationInterface.getFrame() < animationInterface.getAnimationSize() - 1) {
                    int delta;
                    delta = animationInterface.getFrame() * 20;
                    animationInterface.paintXY(graphics, x + this.dx, y - delta + this.dy);
                    animationInterface.nextFrame();
                }
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            CanvasStrings canvasStrings;
            commonStrings = CommonStrings_getInstance();
            canvasStrings = CanvasStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, canvasStrings.PAINT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void AnimationDamageFloaters_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


