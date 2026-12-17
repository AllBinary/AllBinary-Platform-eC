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
// package org.allbinary.game.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FeaturedResourceFactory"
import "BasicArrayListUtil"
import "BasicArrayList"
import "ResourceRelativeRelationshipFactoryInterface"
import "StringMaker"
import "AllBinaryLayer"
import "PointFactory"
import "BasicArrayListD"
import "RelativeRelationship"
import "RelativeLayerRelationship"

public class FeaturedResourceRelativeRelationshipFactory : FeaturedResourceFactory
{
public:
   BasicArrayListUtil basicArrayListUtil;

   void jfields_FeaturedResourceRelativeRelationshipFactory()
   {
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
   }
   FeaturedResourceRelativeRelationshipFactory jinit_FeaturedResourceRelativeRelationshipFactory_0()
   {
      jinit_FeaturedResourceFactory_0();
      jfields_FeaturedResourceRelativeRelationshipFactory();
      {
      }
      return this;
   }
   virtual BasicArrayList getRelativeRelationshipList(JString resource, AllBinaryLayer layer)
   {
      BasicArrayList jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        BasicArrayList featureReleaseList;
        int size;
        featureReleaseList = this.getList();
        jtemp1 = this.getList();
        size = jtemp1.size();
        { int index; for (index = 0; index < size; index++) {
            JObject featureInterface;
            featureInterface = ((JObject)(featureReleaseList.objectArray[JR_index((void *)(featureReleaseList.objectArray), index)]));
            if (((bool (*)(void *))JR_method(featureInterface, "isFeature"))(featureInterface)) {
                BasicArrayList list;
                list = ((BasicArrayList)((void * (*)(void *, void *))JR_method(featureInterface, "getResourceRelativeRelationshipList"))(featureInterface, resource));
                if (list != this.basicArrayListUtil.getImmutableInstance()) {
                    return this.duplicate(list, layer);
                }
            }
        } }
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = jtemp4.append(JR_lit("Not available for current feature selection or Resource: "));
        jtemp2 = jtemp3.append(resource);
        JR_throw((Exception { }).jinit_Exception_1(jtemp2.toString()));
   }
   BasicArrayList duplicate(BasicArrayList list, AllBinaryLayer layer)
   {
      BasicArrayListUtil jtemp5;
        PointFactory pointFactory;
        BasicArrayList newList;
        int size;
        pointFactory = PointFactory_getInstance();
        newList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            RelativeRelationship relativeRelationship;
            relativeRelationship = ((RelativeRelationship)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            jtemp5 = BasicArrayListUtil_getInstance();
            newList.add((RelativeLayerRelationship { }).jinit_RelativeLayerRelationship_3(layer, pointFactory.createXY(relativeRelationship.getX(), relativeRelationship.getY()), jtemp5.getImmutableInstance()));
        } }
        return newList;
   }
};

FeaturedResourceRelativeRelationshipFactory FeaturedResourceRelativeRelationshipFactory_INSTANCE;

void FeaturedResourceRelativeRelationshipFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FeaturedResourceRelativeRelationshipFactory_INSTANCE = (FeaturedResourceRelativeRelationshipFactory { }).jinit_FeaturedResourceRelativeRelationshipFactory_0();
}

FeaturedResourceRelativeRelationshipFactory FeaturedResourceRelativeRelationshipFactory_getInstance()
{
        return (FeaturedResourceRelativeRelationshipFactory_jclinit(), FeaturedResourceRelativeRelationshipFactory_INSTANCE);
}


