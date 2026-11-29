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
import "BasicGeographicMapExtractedPathCacheFactory"

public class BasicGeographicMapExtractedPathsCacheFactory : BaseBasicArrayListCache
{
public:
   int maxConcurrentPaths;
   int maxPaths;
   BasicGeographicMapExtractedPathsCacheFactory jinit_BasicGeographicMapExtractedPathsCacheFactory_0()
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
   virtual BasicArrayList getPaths()
   {
        if (this.list.size() > 0) {
            return ((BasicArrayList)(this.list.removeAt(0)));
        } else {
            return (BasicArrayListS { }).jinit_BasicArrayListS_1(this.maxPaths);
        }
   }
   virtual void release(BasicArrayList list)
   {
      BasicGeographicMapExtractedPathCacheFactory jtemp1;
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            jtemp1 = BasicGeographicMapExtractedPathCacheFactory_getInstance();
            jtemp1.release(((BasicArrayList)(list.get_(index))));
        } }
        list.clear();
        this.list.add(list);
   }
};

BasicGeographicMapExtractedPathsCacheFactory BasicGeographicMapExtractedPathsCacheFactory_instance;

void BasicGeographicMapExtractedPathsCacheFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicGeographicMapExtractedPathsCacheFactory_instance = (BasicGeographicMapExtractedPathsCacheFactory { }).jinit_BasicGeographicMapExtractedPathsCacheFactory_0();
}

BasicGeographicMapExtractedPathsCacheFactory BasicGeographicMapExtractedPathsCacheFactory_getInstance()
{
        return (BasicGeographicMapExtractedPathsCacheFactory_jclinit(), BasicGeographicMapExtractedPathsCacheFactory_instance);
}


