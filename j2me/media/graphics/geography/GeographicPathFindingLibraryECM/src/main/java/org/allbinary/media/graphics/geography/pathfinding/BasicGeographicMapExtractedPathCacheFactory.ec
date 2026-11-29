// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseBasicArrayListCache"
import "BasicArrayListS"
import "BasicArrayList"

public class BasicGeographicMapExtractedPathCacheFactory : BaseBasicArrayListCache
{
public:
   int maxConcurrentPaths;
   int maxPaths;
   BasicGeographicMapExtractedPathCacheFactory jinit_BasicGeographicMapExtractedPathCacheFactory_0()
   {
      jinit_BaseBasicArrayListCache_0();
      {
      }
      return this;
   }
   virtual void init(int maxConcurrentPaths, int maxPaths)
   {
        if (maxConcurrentPaths != this.maxConcurrentPaths) {
            { int index; for (index = maxConcurrentPaths; index >= this.maxConcurrentPaths; index--) {
                this.list.add((BasicArrayListS { }).jinit_BasicArrayListS_1(maxPaths));
            } }
            this.maxConcurrentPaths = maxConcurrentPaths;
        }
        this.maxPaths = maxPaths;
   }
   virtual BasicArrayList getPath()
   {
        if (this.list.size() > 0) {
            return ((BasicArrayList)(this.list.removeAt(0)));
        } else {
            return (BasicArrayListS { }).jinit_BasicArrayListS_1(this.maxPaths);
        }
   }
   virtual void release(BasicArrayList list)
   {
        list.clear();
        this.list.add(list);
   }
};

BasicGeographicMapExtractedPathCacheFactory BasicGeographicMapExtractedPathCacheFactory_instance;

void BasicGeographicMapExtractedPathCacheFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicGeographicMapExtractedPathCacheFactory_instance = (BasicGeographicMapExtractedPathCacheFactory { }).jinit_BasicGeographicMapExtractedPathCacheFactory_0();
}

BasicGeographicMapExtractedPathCacheFactory BasicGeographicMapExtractedPathCacheFactory_getInstance()
{
        return (BasicGeographicMapExtractedPathCacheFactory_jclinit(), BasicGeographicMapExtractedPathCacheFactory_instance);
}


