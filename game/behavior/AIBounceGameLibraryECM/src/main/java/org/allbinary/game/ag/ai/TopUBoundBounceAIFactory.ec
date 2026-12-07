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
import "ArtificialIntelligenceInterfaceFactoryInterface"
import "VelocityInterfaceCompositeInterface"
import "VelocityInterface"
import "PointFactory"
import "GPoint"
import "DisplayInfoSingleton"
import "Rectangle"
import "BoundBounceAI"
import "TopULayerBounds"
import "ReverseVelocityBoundsVisitor"
import "ArtificialIntelligenceInterface"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"

public class TopUBoundBounceAIFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   TopUBoundBounceAIFactory jinit_TopUBoundBounceAIFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      BasicDecimal jtemp1;
      PointFactory jtemp2;
        JObject velocityInterfaceCompositeInterface;
        JObject velocityInterface;
        int maxDistancePerTick;
        int halfWidth;
        int halfHeight;
        GPoint point;
        DisplayInfoSingleton displayInfo;
        Rectangle rectangle;
        velocityInterfaceCompositeInterface = ((JObject)(ownerLayerInterface));
        velocityInterface = ((JObject)(((BasicVelocityProperties)((void * (*)(void *))JR_method(velocityInterfaceCompositeInterface, "getVelocityProperties"))(velocityInterfaceCompositeInterface))));
        jtemp1 = ((BasicDecimal)((void * (*)(void *))JR_method(velocityInterface, "getVelocityXBasicDecimalP"))(velocityInterface));
        maxDistancePerTick = (((int (*)(void *))JR_method(velocityInterface, "getMaxForwardVelocity"))(velocityInterface) >> jtemp1.getScaledFactor());
        halfWidth = ownerLayerInterface.getWidth() * 2 + maxDistancePerTick + 1;
        halfHeight = ownerLayerInterface.getHeight() * 2 + maxDistancePerTick + 1;
        jtemp2 = PointFactory_getInstance();
        point = jtemp2.createXY(halfWidth, halfHeight + 60);
        displayInfo = DisplayInfoSingleton_getInstance();
        rectangle = (Rectangle { }).jinit_Rectangle_3(point, (displayInfo.getLastWidth() - halfWidth - point.getX()), (displayInfo.getLastHeight() - halfHeight - point.getY()));
        return (BoundBounceAI { }).jinit_BoundBounceAI_4(ownerLayerInterface, gameInput, (TopULayerBounds { }).jinit_TopULayerBounds_1(rectangle), (ReverseVelocityBoundsVisitor { }).jinit_ReverseVelocityBoundsVisitor_1(ownerLayerInterface));
   }
};


void TopUBoundBounceAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


