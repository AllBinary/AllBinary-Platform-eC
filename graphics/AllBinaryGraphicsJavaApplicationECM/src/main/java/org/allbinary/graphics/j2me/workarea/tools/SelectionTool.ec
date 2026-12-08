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
// package org.allbinary.graphics.j2me.workarea.tools
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GraphicItemInterface"
import "LogUtil"
import "CommonStrings"
import "CanvasJPanel"
import "Color"
import "MutableTreeNode"
import "Points"
import "GPoint"
import "HashMap"
import "LinesGraphicItem"
import "RectangleCollisionPointUtil"
import "BasicColorFactory"
import "Graphics"
import "IntegerDimension"
import "Node"
import "CanvasDom"
import "PointFactory"
import "MouseEvent"
import "MouseStrings"
import "KeyEvent"

public class SelectionTool : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CanvasJPanel canvasJPanel;
   bool active;
   bool controlIdDown;
   Color rectColor;
   GPoint startPoint;
   GPoint endPoint;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GraphicItemInterface") || JObject::jimplements(jname);
   }

   void jfields_SelectionTool()
   {
      BasicColorFactory jtemp3;
      PointFactory jtemp4;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.active = true;
    jtemp3 = BasicColorFactory_getInstance();
    this.rectColor = (Color { }).jinit_Color_1_int(jtemp3.RED.intValue());
    jtemp4 = PointFactory_getInstance();
    this.startPoint = jtemp4.ZERO_ZERO;
    this.endPoint = this.startPoint;
   }
   SelectionTool jinit_SelectionTool_1(CanvasJPanel canvasJPanel)
   {
      jinit_JObject_0();
      jfields_SelectionTool();
      {
        this.canvasJPanel = canvasJPanel;
      }
      return this;
   }
   virtual void setColor(Color color)
   {
   }
   virtual MutableTreeNode getTreeNode()
   {
        return null;
   }
   virtual Points getPointsInterface()
   {
        return null;
   }
   virtual void setPointsInterface(Points points)
   {
   }
   virtual bool isValid()
   {
        return true;
   }
   virtual bool isActive()
   {
        return this.active;
   }
   virtual void deactivate()
   {
   }
   virtual void activate()
   {
   }
   virtual void setFulcrumPoint(GPoint point)
   {
   }
   virtual void translate(int x, int y)
   {
   }
   virtual void setRotate(double theta)
   {
   }
   virtual void addRotate(double theta)
   {
   }
   virtual void setAngle(double angle)
   {
   }
   virtual void addAngle(double angle)
   {
   }
   virtual double getAngle()
   {
        return 0.0;
   }
   void makeSelection()
   {
      Points jtemp2;
        int xRect;
        int xRect2;
        int yRect;
        int yRect2;
        HashMap hashMap;
        JObject * graphicItemArray;
        int size;
        xRect = this.getXRect();
        xRect2 = ((this.endPoint.getX() - this.startPoint.getX()) < 0 ? -(this.endPoint.getX() - this.startPoint.getX()) : (this.endPoint.getX() - this.startPoint.getX())) + xRect;
        yRect = this.getYRect();
        yRect2 = ((this.endPoint.getY() - this.startPoint.getY()) < 0 ? -(this.endPoint.getY() - this.startPoint.getY()) : (this.endPoint.getY() - this.startPoint.getY())) + yRect;
        hashMap = this.canvasJPanel.getGraphicItemHashMap();
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(hashMap.keySet(), "toArray"))(hashMap.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            JObject item;
            item = ((JObject)(hashMap.get_(graphicItemArray[index])));
            if (((JString)((void * (*)(void *))JR_method(item, "getName"))(item)) == LinesGraphicItem_getStaticName()) {
                jtemp2 = ((Points)((void * (*)(void *))JR_method(item, "getPointsInterface"))(item));
                if (RectangleCollisionPointUtil_allPointsInsideCell(xRect, yRect, xRect2, yRect2, jtemp2.getPoints(), this.canvasJPanel.getXPixelsPerWorkAreaPixel(), this.canvasJPanel.getYPixelsPerWorkAreaPixel())) {
                    ((void (*)(void *, void *))JR_method(item, "setColor"))(item, Color_YELLOW);
                    ((void (*)(void *))JR_method(item, "activate"))(item);
                } else if (!this.controlIdDown) {
                    ((void (*)(void *, void *))JR_method(item, "setColor"))(item, Color_WHITE);
                    ((void (*)(void *))JR_method(item, "deactivate"))(item);
                }
            }
        } }
   }
   virtual int getXRect()
   {
        int xDiff;
        int xRect;
        xDiff = this.endPoint.getX() - this.startPoint.getX();
        xRect = this.startPoint.getX();
        if (xDiff < 0) {
            xRect = this.endPoint.getX();
        }
        return xRect;
   }
   virtual int getYRect()
   {
        int yDiff;
        int yRect;
        yDiff = this.endPoint.getY() - this.startPoint.getY();
        yRect = this.startPoint.getY();
        if (yDiff < 0) {
            yRect = this.endPoint.getY();
        }
        return yRect;
   }
   virtual void paint(Graphics g, Double canvasAngle, IntegerDimension dimension, int x, int y)
   {
        int xRect;
        int width;
        int yRect;
        int height;
        g.setColor(this.rectColor);
        xRect = this.getXRect();
        width = ((this.endPoint.getX() - this.startPoint.getX()) < 0 ? -(this.endPoint.getX() - this.startPoint.getX()) : (this.endPoint.getX() - this.startPoint.getX()));
        yRect = this.getYRect();
        height = ((this.endPoint.getY() - this.startPoint.getY()) < 0 ? -(this.endPoint.getY() - this.startPoint.getY()) : (this.endPoint.getY() - this.startPoint.getY()));
        g.drawRect(xRect, yRect, width, height);
   }
   virtual Node toDom(CanvasDom canvasDom)
   {
        return null;
   }
   virtual GPoint removePoint()
   {
        return null;
   }
   virtual void addPoint(GPoint point)
   {
   }
   virtual JString getName()
   {
        return (SelectionTool_jclinit(), SelectionTool_NAME);
   }
   virtual void mouseClicked(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
   }
   virtual void mouseMoved(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
   }
   virtual void mouseEntered(MouseEvent mouseEvent)
   {
   }
   virtual void mouseExited(MouseEvent mouseEvent)
   {
   }
   virtual void mousePressed(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
      MouseStrings jtemp5;
      PointFactory jtemp6;
        jtemp5 = MouseStrings_getInstance();
        this.logUtil.putF(this.commonStrings.START, this, jtemp5.MOUSE_PRESSED);
        jtemp6 = PointFactory_getInstance();
        this.startPoint = jtemp6.createXY(mouseEvent.getX(), mouseEvent.getY());
        this.endPoint = this.startPoint;
   }
   virtual void mouseReleased(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
      MouseStrings jtemp7;
      PointFactory jtemp8;
        jtemp7 = MouseStrings_getInstance();
        this.logUtil.putF(this.commonStrings.START, this, jtemp7.MOUSE_RELEASED);
        jtemp8 = PointFactory_getInstance();
        this.endPoint = jtemp8.createXY(mouseEvent.getX(), mouseEvent.getY());
        this.active = false;
        this.makeSelection();
   }
   virtual void mouseDragged(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
      PointFactory jtemp9;
        jtemp9 = PointFactory_getInstance();
        this.endPoint = jtemp9.createXY(mouseEvent.getX(), mouseEvent.getY());
   }
   virtual void keyPressed(KeyEvent keyEvent)
   {
        if (keyEvent.getKeyCode() == keyEvent.VK_CONTROL) {
            this.controlIdDown = true;
        }
   }
   virtual void keyReleased(KeyEvent keyEvent)
   {
        if (keyEvent.getKeyCode() == keyEvent.VK_CONTROL) {
            this.controlIdDown = false;
        }
   }
   virtual void keyTyped(KeyEvent keyEvent)
   {
   }
   virtual JObject duplicate()
   {
        return null;
   }
};

JString SelectionTool_NAME;

void SelectionTool_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SelectionTool_NAME = JR_lit("Selection Tool");
}

JString SelectionTool_getStaticName()
{
        return (SelectionTool_jclinit(), SelectionTool_NAME);
}


