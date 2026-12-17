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
import "FeaturedResourceFactory"
import "Rectangle"
import "PointFactory"
import "BasicArrayList"
import "GameConfigurationCentral"
import "FeatureResourceAnimationInterfaceFactoryInterface"
import "RectangleFactory"
import "StringMaker"
import "ProceduralAnimationInterfaceFactoryInterface"
import "AnimationInterfaceFactoryInterface"
import "BasicArrayListD"
import "BasicAnimationInterfaceFactoryInterface"
import "NullAnimationFactory"
import "CommonSeps"
import "StringUtil"

public class FeaturedAnimationInterfaceFactoryInterfaceFactory : FeaturedResourceFactory
{
public:
   FeaturedAnimationInterfaceFactoryInterfaceFactory jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0()
   {
      jinit_FeaturedResourceFactory_0();
      {
      }
      return this;
   }
   virtual Rectangle getRectangle(JString resource)
   {
        return this.getRectangleXY(resource, 0, 0);
   }
   virtual Rectangle getRectangleXY(JString resource, int x, int y)
   {
      Integer jtemp1;
      GameConfigurationCentral jtemp2;
      BasicArrayList jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        PointFactory pointFactory;
        BasicArrayList list;
        int scale;
        int size;
        pointFactory = PointFactory_getInstance();
        list = this.getList();
        jtemp2 = GameConfigurationCentral_getInstance();
        jtemp1 = jtemp2.SCALE.getValue();
        scale = jtemp1.intValue();
        jtemp3 = this.getList();
        size = jtemp3.size();
        { int index; for (index = 0; index < size; index++) {
            JObject featureInterface;
            featureInterface = ((JObject)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            if (((bool (*)(void *))JR_method(featureInterface, "isFeature"))(featureInterface)) {
                Rectangle rectangle;
                rectangle = ((Rectangle)((void * (*)(void *, void *))JR_method(featureInterface, "getRectangle"))(featureInterface, resource));
                if (rectangle != (RectangleFactory_jclinit(), RectangleFactory_SINGLETON)) {
                    return (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(x, y), ((rectangle.getWidth() * scale) >> 1), ((rectangle.getHeight() * scale) >> 1));
                }
            }
        } }
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(JR_lit("No rectangle available for current feature selection or Resource: "));
        jtemp4 = jtemp5.append(resource);
        JR_throw((Exception { }).jinit_Exception_1(jtemp4.toString()));
   }
   virtual JObject getProcedural(JString resource)
   {
        return ((JObject)(this.getBasicAnimationInterfaceFactoryInstance(resource)));
   }
   virtual JObject get_(JString resource)
   {
        return ((JObject)(this.getBasicAnimationInterfaceFactoryInstance(resource)));
   }
   JObject getBasicAnimationInterfaceFactoryInstance(JString resource)
   {
      BasicArrayList jtemp7;
      CommonSeps jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      CommonSeps jtemp13;
      JObject jtemp14;
      CommonSeps jtemp15;
      CommonSeps jtemp16;
      StringUtil jtemp17;
      ABHashtable jtemp18;
        BasicArrayList list;
        BasicArrayList resourceTypeAvailableList;
        int size;
        JObject featureInterface;
        JObject animationInterfaceFactoryInterface;
        list = this.getList();
        resourceTypeAvailableList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp7 = this.getList();
        size = jtemp7.size();
        featureInterface = null;
        animationInterfaceFactoryInterface = null;
        { int index; for (index = 0; index < size; index++) {
            featureInterface = ((JObject)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            if (((bool (*)(void *))JR_method(featureInterface, "isFeature"))(featureInterface)) {
                resourceTypeAvailableList.add(featureInterface);
                animationInterfaceFactoryInterface = ((JObject)((void * (*)(void *, void *))JR_method(featureInterface, "getBasicAnimationInterfaceFactoryInstance"))(featureInterface, resource));
                if (animationInterfaceFactoryInterface != (NullAnimationFactory_jclinit(), NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORY)) {
                    return animationInterfaceFactoryInterface;
                }
            }
        } }
        if (resourceTypeAvailableList.size() > 0) {
            JString NO_ANIMATION_AVAILABLE_FROM;
            JString FOR_FACTORIES;
            JString FOR_RESOURCE;
            JString HAS_KEY;
            JString RESOURCES_LABEL;
            StringMaker stringBuffer;
            int size2;
            NO_ANIMATION_AVAILABLE_FROM = JR_lit("No animation available from: ");
            FOR_FACTORIES = JR_lit(" factories: ");
            FOR_RESOURCE = JR_lit(" for Resource: ");
            HAS_KEY = JR_lit(" has: ");
            RESOURCES_LABEL = JR_lit(" resources ");
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(NO_ANIMATION_AVAILABLE_FROM);
            stringBuffer.appendint(resourceTypeAvailableList.size());
            jtemp13 = CommonSeps_getInstance();
            stringBuffer.append(jtemp13.FORWARD_SLASH);
            stringBuffer.appendint(size);
            stringBuffer.append(FOR_FACTORIES);
            size2 = resourceTypeAvailableList.size();
            { int index; for (index = 0; index < size2; index++) {
                jtemp14 = resourceTypeAvailableList.get_(index);
                stringBuffer.append(jtemp14.toString());
                jtemp15 = CommonSeps_getInstance();
                stringBuffer.append(jtemp15.COMMA_SEP);
            } }
            stringBuffer.append(FOR_RESOURCE);
            stringBuffer.append(resource);
            { int index; for (index = 0; index < size; index++) {
                jtemp16 = CommonSeps_getInstance();
                stringBuffer.append(jtemp16.NEW_LINE);
                featureInterface = ((JObject)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
                if (((bool (*)(void *))JR_method(featureInterface, "isFeature"))(featureInterface)) {
                    jtemp17 = StringUtil_getInstance();
                    stringBuffer.append(jtemp17.toString1(featureInterface));
                    stringBuffer.append(HAS_KEY);
                    jtemp18 = ((ABHashtable)((void * (*)(void *))JR_method(featureInterface, "getHashtable"))(featureInterface));
                    stringBuffer.appendint(jtemp18.size());
                    stringBuffer.append(RESOURCES_LABEL);
                }
            } }
            JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
        } else {
            StringMaker stringBuffer;
            JString result;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            { int index; for (index = 0; index < size; index++) {
                featureInterface = ((JObject)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(featureInterface, "toString"))(featureInterface)));
                jtemp8 = CommonSeps_getInstance();
                stringBuffer.append(jtemp8.SPACE);
            } }
            result = stringBuffer.toString();
            stringBuffer.delete_(0, stringBuffer.length());
            jtemp12 = stringBuffer.append(JR_lit("No feature resource type available for Resource: "));
            jtemp11 = jtemp12.append(resource);
            jtemp10 = jtemp11.append(JR_lit(" Resource Factories Available: "));
            jtemp9 = jtemp10.append(result);
            JR_throw((Exception { }).jinit_Exception_1(jtemp9.toString()));
        }
   }
};

FeaturedAnimationInterfaceFactoryInterfaceFactory FeaturedAnimationInterfaceFactoryInterfaceFactory_INSTANCE;

void FeaturedAnimationInterfaceFactoryInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FeaturedAnimationInterfaceFactoryInterfaceFactory_INSTANCE = (FeaturedAnimationInterfaceFactoryInterfaceFactory { }).jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0();
}

FeaturedAnimationInterfaceFactoryInterfaceFactory FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance()
{
        return (FeaturedAnimationInterfaceFactoryInterfaceFactory_jclinit(), FeaturedAnimationInterfaceFactoryInterfaceFactory_INSTANCE);
}


