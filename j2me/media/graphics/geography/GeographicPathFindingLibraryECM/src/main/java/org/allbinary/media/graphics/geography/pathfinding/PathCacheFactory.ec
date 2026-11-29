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
// package org.allbinary.media.graphics.geography.pathfinding
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListUtil"
import "StdUtil"
import "ABHashtable"
import "BasicArrayList"

public class PathCacheFactory : JObject
{
public:
   BasicArrayListUtil basicArrayListUtil;
   ABHashtable hashtable;

   void jfields_PathCacheFactory()
   {
      StdUtil jtemp1;
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }
   PathCacheFactory jinit_PathCacheFactory_0()
   {
      jinit_JObject_0();
      jfields_PathCacheFactory();
      {
      }
      return this;
   }
   virtual int getSize()
   {
        return this.hashtable.size();
   }
   virtual void add(Integer pathId, BasicArrayList list)
   {
        this.hashtable.put_2_ObjectObject(pathId, list);
   }
   virtual void remove(Integer pathId)
   {
        this.hashtable.remove(pathId);
   }
   virtual void removeAll()
   {
        this.hashtable.clear();
        if (this.hashtable.size() > 0) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Did not clear")));
        }
   }
   virtual BasicArrayList getOrCreate(Integer pathIdInteger)
   {
        JObject listCanBeNull;
        listCanBeNull = this.hashtable.get_(pathIdInteger);
        if (listCanBeNull == null) {
            listCanBeNull = this.basicArrayListUtil.getImmutableInstance();
        }
        return ((BasicArrayList)(listCanBeNull));
   }
};

PathCacheFactory PathCacheFactory_pathFactory;

void PathCacheFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PathCacheFactory_pathFactory = (PathCacheFactory { }).jinit_PathCacheFactory_0();
}

PathCacheFactory PathCacheFactory_getInstance()
{
        return (PathCacheFactory_jclinit(), PathCacheFactory_pathFactory);
}


