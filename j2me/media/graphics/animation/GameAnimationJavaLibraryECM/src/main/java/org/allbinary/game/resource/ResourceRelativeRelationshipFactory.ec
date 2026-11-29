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
import "ResourceRelativeRelationshipFactoryInterface"
import "BasicArrayListUtil"
import "StdUtil"
import "ABHashtable"
import "BasicArrayList"
import "BasicArrayListD"
import "RelativeRelationship"

public class ResourceRelativeRelationshipFactory : JObject
{
public:
   BasicArrayListUtil basicArrayListUtil;
   ABHashtable hashtable;
   bool initialized;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ResourceRelativeRelationshipFactoryInterface") || !strcmp(jname, "GameFeatureControlledInterface") || JObject::jimplements(jname);
   }

   void jfields_ResourceRelativeRelationshipFactory()
   {
      StdUtil jtemp1;
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }

   ResourceRelativeRelationshipFactory jinit_ResourceRelativeRelationshipFactory_0()
   {
      jinit_JObject_0();
      jfields_ResourceRelativeRelationshipFactory();
      return this;
   }
   virtual void init(int level)
   {
        this.setInitialized(true);
   }
   virtual BasicArrayList getResourceRelativeRelationshipList(JString resource)
   {
        JObject listCanBeNull;
        listCanBeNull = this.hashtable.get_(resource);
        if (listCanBeNull == null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        return ((BasicArrayList)(listCanBeNull));
   }
   virtual void addResourceRelativeRelationship(JString resource, RelativeRelationship hardPoint)
   {
        BasicArrayList list;
        list = this.getResourceRelativeRelationshipList(resource);
        if (list == this.basicArrayListUtil.getImmutableInstance()) {
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        }
        list.add(hardPoint);
        this.hashtable.put_2_ObjectObject(resource, list);
   }
   virtual bool isLoadingLevel(int level)
   {
        return false;
   }
   virtual bool isFeature()
   {
        return false;
   }
   virtual void setInitialized(bool initialized)
   {
        this.initialized = initialized;
   }
   virtual bool isInitialized()
   {
        return this.initialized;
   }
};


void ResourceRelativeRelationshipFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


