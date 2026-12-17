// Generated Code Do Not Modify
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FixedPoint"

public class PGUtil : JObject
{
public:

   PGUtil jinit_PGUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void flattenCubicBezier(int x0, int y0, int x1, int y1, int x2, int y2, int x3, int y3, int * outX, int * outY, int * count, int maxPoints)
   {
        FixedPoint fixedPoint;
        int steps;
        fixedPoint = FixedPoint_getInstance();
        steps = 10;
        { int i; for (i = 1; i <= steps; i++) {
            int t;
            int mt;
            int mt3;
            int mt2t3;
            int mtt23;
            int t3;
            int x;
            int y;
            t = fixedPoint.div(fixedPoint.toFixed_1_double(((double) i)), fixedPoint.toFixed_1_double(steps));
            mt = fixedPoint.ONE - t;
            mt3 = fixedPoint.mul(fixedPoint.mul(mt, mt), mt);
            mt2t3 = 3 * fixedPoint.mul(fixedPoint.mul(mt, mt), t);
            mtt23 = 3 * fixedPoint.mul(fixedPoint.mul(mt, t), t);
            t3 = fixedPoint.mul(fixedPoint.mul(t, t), t);
            x = fixedPoint.mul(mt3, x0) + fixedPoint.mul(mt2t3, x1) + fixedPoint.mul(mtt23, x2) + fixedPoint.mul(t3, x3);
            y = fixedPoint.mul(mt3, y0) + fixedPoint.mul(mt2t3, y1) + fixedPoint.mul(mtt23, y2) + fixedPoint.mul(t3, y3);
            if (count[JR_index((void *)(count), 0)] < maxPoints) {
                outX[JR_index((void *)(outX), count[JR_index((void *)(count), 0)])] = x;
                outY[JR_index((void *)(outY), count[JR_index((void *)(count), 0)])] = y;
                count[JR_index((void *)(count), 0)]++;
            }
        } }
   }
};

PGUtil PGUtil_instance;

void PGUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PGUtil_instance = (PGUtil { }).jinit_PGUtil_0();
}

PGUtil PGUtil_getInstance()
{
        return (PGUtil_jclinit(), PGUtil_instance);
}


