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
import "LayerBounds"
import "BoundsVisitorInterface"
import "AllBinaryLayer"
import "GameInput"
import "Rectangle"
import "Graphics"
import "AllBinaryLayerManager"

public class BoundBounceAI : BasicAI
{
public:
   int currentRelativeAngle;
   LayerBounds layerBounds;
   JObject boundsVisitorInterface;

   void jfields_BoundBounceAI()
   {
    this.currentRelativeAngle = 0;
   }
   BoundBounceAI jinit_BoundBounceAI_4(AllBinaryLayer ownerLayerInterface, GameInput gameInput, LayerBounds layerBounds, JObject boundsVisitorInterface)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_BoundBounceAI();
        this.layerBounds = layerBounds;
        this.boundsVisitorInterface = boundsVisitorInterface;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        Rectangle rectange;
        rectange = this.layerBounds.getRectangleP();
        
        
        graphics.drawRect(rectange.getPoint().getX(), rectange.getPoint().getY(), rectange.getWidth(), rectange.getHeight());
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        this.layerBounds.visit(this.boundsVisitorInterface);
   }
};


void BoundBounceAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


