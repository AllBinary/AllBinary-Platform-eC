// Generated Code Do Not Modify
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PathParser"
import "FixedPoint"

public class PolygonRasterizer : JObject
{
public:

   PolygonRasterizer jinit_PolygonRasterizer_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int * getPixelBuffer(JString svgPath, int * pathX, int * pathY, int * pixelBuffer, int width, int height)
   {
      PolygonRasterizer jtemp1;
        int pointCount;
        pointCount = PathParser_parsePath(svgPath, (void *)(pathX), (void *)(pathY), JR_len(pathX));
        { int i; for (i = 0; i < JR_len(pixelBuffer); i++) {
            pixelBuffer[JR_index((void *)(pixelBuffer), i)] = ((int32_t) 0xFFFFFFFFu);
        } }
        jtemp1 = PolygonRasterizer_getInstance();
        jtemp1.fillPolygon((void *)(pathX), (void *)(pathY), pointCount, (void *)(pixelBuffer), width, height, ((int32_t) 0xFFFF00FFu));
        return pixelBuffer;
   }
   virtual void fillPolygon(int * polyX, int * polyY, int numPoints, int * buffer, int width, int height, int colorRGB)
   {
      int jtemp2;
        FixedPoint fixedPoint;
        int * x;
        int * y;
        int minY;
        int maxY;
        int * scanlineX;
        if (numPoints < 3) {
            return;
        }
        fixedPoint = FixedPoint_getInstance();
        x = ((int *) JR_newArray(sizeof(int), numPoints));
        y = ((int *) JR_newArray(sizeof(int), numPoints));
        minY = height;
        maxY = 0;
        { int i; for (i = 0; i < numPoints; i++) {
            x[JR_index((void *)(x), i)] = fixedPoint.toInt(polyX[JR_index((void *)(polyX), i)]);
            y[JR_index((void *)(y), i)] = fixedPoint.toInt(polyY[JR_index((void *)(polyY), i)]);
            if (y[JR_index((void *)(y), i)] < minY) {
                minY = y[JR_index((void *)(y), i)];
            }
            if (y[JR_index((void *)(y), i)] > maxY) {
                maxY = y[JR_index((void *)(y), i)];
            }
        } }
        if (minY < 0) {
            minY = 0;
        }
        if (maxY >= height) {
            maxY = height - 1;
        }
        scanlineX = ((int *) JR_newArray(sizeof(int), numPoints));
        { int scanY; for (scanY = minY; scanY <= maxY; scanY++) {
            int intersectCount;
            intersectCount = 0;
            { int i; for (i = 0; i < numPoints; i++) {
                int next;
                int x1;
                int y1;
                int x2;
                int y2;
                next = (i + 1) % numPoints;
                x1 = x[JR_index((void *)(x), i)];
                y1 = y[JR_index((void *)(y), i)];
                x2 = x[JR_index((void *)(x), next)];
                y2 = y[JR_index((void *)(y), next)];
                if ((y1 < scanY && y2 >= scanY) || (y2 < scanY && y1 >= scanY)) {
                    if (y2 != y1) {
                        int interX;
                        interX = x1 + (scanY - y1) * (x2 - x1) / (y2 - y1);
                        jtemp2 = intersectCount; intersectCount++;
                        scanlineX[JR_index((void *)(scanlineX), jtemp2)] = interX;
                    }
                }
            } }
            { int i; for (i = 0; i < intersectCount - 1; i++) {
                { int j; for (j = i + 1; j < intersectCount; j++) {
                    if (scanlineX[JR_index((void *)(scanlineX), i)] > scanlineX[JR_index((void *)(scanlineX), j)]) {
                        int temp;
                        temp = scanlineX[JR_index((void *)(scanlineX), i)];
                        scanlineX[JR_index((void *)(scanlineX), i)] = scanlineX[JR_index((void *)(scanlineX), j)];
                        scanlineX[JR_index((void *)(scanlineX), j)] = temp;
                    }
                } }
            } }
            { int i; for (i = 0; i < intersectCount; i += 2) {
                int startX;
                int endX;
                int rowOffset;
                if (i + 1 >= intersectCount) {
                    break;
                }
                startX = scanlineX[JR_index((void *)(scanlineX), i)];
                endX = scanlineX[JR_index((void *)(scanlineX), i + 1)];
                if (startX < 0) {
                    startX = 0;
                }
                if (endX >= width) {
                    endX = width - 1;
                }
                rowOffset = scanY * width;
                { int pixelX; for (pixelX = startX; pixelX <= endX; pixelX++) {
                    buffer[JR_index((void *)(buffer), rowOffset + pixelX)] = colorRGB;
                } }
            } }
        } }
   }
   virtual void main_(JString * args)
   {
      PolygonRasterizer jtemp3;
        int width;
        int height;
        int * pathX;
        int * pathY;
        int * pixelBuffer;
        JString svgPath;
        width = 100;
        height = 100;
        pathX = ((int *) JR_newArray(sizeof(int), 200));
        pathY = ((int *) JR_newArray(sizeof(int), 200));
        pixelBuffer = ((int *) JR_newArray(sizeof(int), width * height));
        svgPath = JR_lit("M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z");
        jtemp3 = PolygonRasterizer_getInstance();
        jtemp3.getPixelBuffer(svgPath, (void *)(pathX), (void *)(pathY), (void *)(pixelBuffer), width, height);
   }
};

PolygonRasterizer PolygonRasterizer_instance;

void PolygonRasterizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PolygonRasterizer_instance = (PolygonRasterizer { }).jinit_PolygonRasterizer_0();
}

PolygonRasterizer PolygonRasterizer_getInstance()
{
        return (PolygonRasterizer_jclinit(), PolygonRasterizer_instance);
}


