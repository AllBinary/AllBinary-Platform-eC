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
import "GameInputStrings"
import "DefaultMutableTreeNode"
import "BasicArrayList"
import "GPoint"
import "Color"
import "BasicColorFactory"
import "Points"
import "DomHelper"
import "Node"
import "PointsDomUtil"
import "BasicArrayListD"
import "PointFactory"
import "StatusFactory"
import "BasicGraphicsPipeline"
import "MutableTreeNode"
import "PositionStrings"
import "NodeList"
import "Graphics2D"
import "BasicStroke"
import "PointsUtil"
import "Graphics"
import "IntegerDimension"
import "CanvasDom"
import "MouseEvent"
import "KeyEvent"

public class LinesGraphicItem : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GameInputStrings gameInputStrings;
   DefaultMutableTreeNode treeNode;
   BasicArrayList pointTreeNodeVector;
   GPoint currentMousePoint;
   GPoint fulcrumPoint;
   bool active;
   double theta;
   Color color;
   Points points;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GraphicItemInterface") || JObject::jimplements(jname);
   }

   void jfields_LinesGraphicItem()
   {
      BasicColorFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.gameInputStrings = GameInputStrings_getInstance();
    this.active = false;
    this.theta = 0.0;
    jtemp1 = BasicColorFactory_getInstance();
    this.color = (Color { }).jinit_Color_1_int(jtemp1.WHITE.intValue());
   }
   LinesGraphicItem jinit_LinesGraphicItem_0()
   {
      jinit_JObject_0();
      jfields_LinesGraphicItem();
      {
        this.points = (Points { }).jinit_Points_0();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.init();
            this.active = true;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   LinesGraphicItem jinit_LinesGraphicItem_1(Node linesNode)
   {
      DomHelper jtemp2;
      DomHelper jtemp3;
      DomHelper jtemp4;
      PointsDomUtil jtemp5;
      DomHelper jtemp6;
      PointsDomUtil jtemp7;
      jinit_JObject_0();
      jfields_LinesGraphicItem();
      {
        BasicArrayList lineNodes;
        int numberOfLines;
        this.points = (Points { }).jinit_Points_0();
        this.init();
        this.active = false;
        jtemp2 = DomHelper_getInstance();
        lineNodes = jtemp2.getWithoutTextNodes(linesNode.getChildNodes());
        numberOfLines = lineNodes.size();
        { int index; for (index = 0; index < numberOfLines; index++) {
            Node lineNode;
            BasicArrayList pointNodes;
            Node pointOneNode;
            lineNode = ((Node)(lineNodes.get_(index)));
            jtemp3 = DomHelper_getInstance();
            pointNodes = jtemp3.getWithoutTextNodes(lineNode.getChildNodes());
            jtemp5 = PointsDomUtil_getInstance();
            jtemp4 = DomHelper_getInstance();
            pointOneNode = jtemp4.searchNodeList_2_StringBasicArrayList(jtemp5.POINTONE, pointNodes);
            this.addPoint_1_NodeList(pointOneNode.getChildNodes());
            if (index == numberOfLines - 1) {
                Node pointTwoNode;
                jtemp7 = PointsDomUtil_getInstance();
                jtemp6 = DomHelper_getInstance();
                pointTwoNode = jtemp6.searchNodeList_2_StringBasicArrayList(jtemp7.POINTTWO, pointNodes);
                this.addPoint_1_NodeList(pointTwoNode.getChildNodes());
            }
        } }
        if (numberOfLines == 0) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Lines node does not contain a line")));
        }
      }
      return this;
   }
   virtual void init()
   {
      PointsDomUtil jtemp8;
      PointFactory jtemp9;
        jtemp8 = PointsDomUtil_getInstance();
        this.treeNode = (DefaultMutableTreeNode { }).jinit_DefaultMutableTreeNode_1(JR_concat(JR_ofString(jtemp8.LINES), JR_ofInt(LinesGraphicItem_item)));
        LinesGraphicItem_item++;
        this.points.init();
        this.pointTreeNodeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp9 = PointFactory_getInstance();
        this.fulcrumPoint = jtemp9.createXY(0, 0);
   }
   virtual void translate(int x, int y)
   {
      StatusFactory jtemp10;
        BasicGraphicsPipeline basicGraphicsPipeline;
        jtemp10 = StatusFactory_getInstance();
        jtemp10.setStatus(JR_concat(JR_ofString(JR_lit("Translating: ")), JR_ofObject(this.points.getPoints())));
        basicGraphicsPipeline = (BasicGraphicsPipeline { }).jinit_BasicGraphicsPipeline_1(this.points.getPoints());
        basicGraphicsPipeline.translate(x, y);
        this.points = (Points { }).jinit_Points_0();
        this.points.addPoints(basicGraphicsPipeline.getMatrix());
   }
   virtual void setRotate(double theta)
   {
        while (theta > 2 * Math_PI) {
            theta -= 2 * Math_PI;
        }
        while (theta < 0.0) {
            theta += 2 * Math_PI;
        }
        this.theta = theta;
   }
   virtual void addRotate(double theta)
   {
        this.setRotate(this.theta + theta);
   }
   virtual void setAngle(double angle)
   {
        this.setRotate(((angle) * 3.14159265358979323846 / 180.0));
   }
   virtual void addAngle(double angle)
   {
        this.setRotate(this.theta + ((angle) * 3.14159265358979323846 / 180.0));
   }
   virtual MutableTreeNode getTreeNode()
   {
        return ((MutableTreeNode)(this.treeNode));
   }
   virtual JString getName()
   {
        return (LinesGraphicItem_jclinit(), LinesGraphicItem_NAME);
   }
   void addPoint_1_NodeList(NodeList pointNodes)
   {
      DomHelper jtemp11;
      DomHelper jtemp12;
      PositionStrings jtemp13;
      DomHelper jtemp14;
      PositionStrings jtemp15;
      PointFactory jtemp16;
        BasicArrayList list;
        Node xNode;
        Node xTextNode;
        Integer xInteger;
        Node yNode;
        Node yTextNode;
        Integer yInteger;
        GPoint point;
        jtemp11 = DomHelper_getInstance();
        list = jtemp11.getWithoutTextNodes(pointNodes);
        jtemp13 = PositionStrings_getInstance();
        jtemp12 = DomHelper_getInstance();
        xNode = jtemp12.searchNodeList_2_StringBasicArrayList(jtemp13.X, list);
        xTextNode = xNode.getFirstChild();
        xInteger = (Integer { }).jinit_Integer_1(xTextNode.getNodeValue());
        jtemp15 = PositionStrings_getInstance();
        jtemp14 = DomHelper_getInstance();
        yNode = jtemp14.searchNodeList_2_StringBasicArrayList(jtemp15.Y, list);
        yTextNode = yNode.getFirstChild();
        yInteger = (Integer { }).jinit_Integer_1(yTextNode.getNodeValue());
        jtemp16 = PointFactory_getInstance();
        point = jtemp16.createXY(xInteger.intValue(), yInteger.intValue());
        this.addPoint(point);
   }
   virtual void addPoint(GPoint point)
   {
      BasicArrayList jtemp17;
        jtemp17 = this.points.getPoints();
        jtemp17.add(point);
        this.logUtil.putF(point.toString(), this, JR_lit("addPoint"));
        this.pointTreeNodeVector.add((DefaultMutableTreeNode { }).jinit_DefaultMutableTreeNode_1(point.toString()));
        this.treeNode.add(((DefaultMutableTreeNode)(this.pointTreeNodeVector.get_(this.pointTreeNodeVector.size() - 1))));
   }
   virtual GPoint removePoint()
   {
      BasicArrayList jtemp18;
        GPoint point;
        point = null;
        if (this.points.getSize() > 0) {
            int lastPoint;
            int index;
            lastPoint = this.points.getSize() - 1;
            jtemp18 = this.points.getPoints();
            point = ((GPoint)(jtemp18.removeAt(lastPoint)));
            index = this.pointTreeNodeVector.size() - 1;
            if (index > 0) {
                this.treeNode.remove(((DefaultMutableTreeNode)(this.pointTreeNodeVector.get_(index))));
                this.pointTreeNodeVector.remove(index);
            }
        }
        return point;
   }
   virtual bool isActive()
   {
        return this.active;
   }
   virtual void deactivate()
   {
        this.active = false;
   }
   virtual void activate()
   {
        this.active = true;
   }
   virtual void duplicatePoints(BasicArrayList list)
   {
      BasicArrayList jtemp19;
      PointFactory jtemp20;
        int size;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            GPoint point;
            point = ((GPoint)(list.get_(index)));
            if (point != null) {
                jtemp20 = PointFactory_getInstance();
                jtemp19 = this.points.getPoints();
                jtemp19.add(jtemp20.createXY(point.getX(), point.getY()));
                this.pointTreeNodeVector.add((DefaultMutableTreeNode { }).jinit_DefaultMutableTreeNode_1(point.toString()));
                this.treeNode.add(((DefaultMutableTreeNode)(this.pointTreeNodeVector.get_(this.pointTreeNodeVector.size() - 1))));
            }
        } }
   }
   virtual JObject duplicate()
   {
        LinesGraphicItem linesGraphicItem;
        linesGraphicItem = (LinesGraphicItem { }).jinit_LinesGraphicItem_0();
        linesGraphicItem.duplicatePoints(this.points.getPoints());
        linesGraphicItem.deactivate();
        return linesGraphicItem;
   }
   virtual double getAngle()
   {
        return ((this.theta) * 180.0 / 3.14159265358979323846);
   }
   virtual void setFulcrumPoint(GPoint point)
   {
        this.fulcrumPoint = point;
   }
   virtual void paint(Graphics g, Double canvasAngle, IntegerDimension dimension, int x, int y)
   {
      BasicArrayList jtemp21;
      PointsUtil jtemp22;
      PointFactory jtemp23;
      BasicArrayList jtemp24;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Graphics2D graphics;
            BasicArrayList tempPointVector;
            int size;
            GPoint firstPoint;
            graphics = ((Graphics2D)(g));
            graphics.setColor(this.getColor());
            graphics.setStroke((BasicStroke { }).jinit_BasicStroke_1(x));
            if (this.isActive() && this.currentMousePoint != null) {
                jtemp21 = this.points.getPoints();
                jtemp21.add(this.currentMousePoint);
            }
            jtemp23 = PointFactory_getInstance();
            jtemp22 = PointsUtil_getInstance();
            tempPointVector = jtemp22.doTransforms(this.points.getPoints(), canvasAngle, jtemp23.createXY(dimension.getWidth(), dimension.getHeight()));
            if (this.isActive() && this.currentMousePoint != null) {
                jtemp24 = this.points.getPoints();
                this.currentMousePoint = ((GPoint)(jtemp24.removeAt(this.points.getSize() - 1)));
            }
            size = tempPointVector.size();
            firstPoint = null;
            if (size > 0) {
                firstPoint = ((GPoint)(tempPointVector.get_(0)));
            }
            { int index; for (index = 1; index < size; index++) {
                GPoint secondPoint;
                secondPoint = ((GPoint)(tempPointVector.get_(index)));
                graphics.drawLine((firstPoint.getX() * x) - (x / 4), (firstPoint.getY() * y) - (y / 4), (secondPoint.getX() * x) - (x / 4), (secondPoint.getY() * y) - (y / 4));
                firstPoint = secondPoint;
            } }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("mouseMoved"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Node toDom(CanvasDom canvasDom)
   {
      PointsDomUtil jtemp25;
        jtemp25 = PointsDomUtil_getInstance();
        return jtemp25.toDom(canvasDom, this.points.getPoints());
   }
   virtual bool isValid()
   {
        return this.points.isValid();
   }
   virtual Points getPointsInterface()
   {
        return this.points;
   }
   virtual void setPointsInterface(Points points)
   {
        this.points = points;
   }
   virtual Color getColor()
   {
        return this.color;
   }
   virtual void setColor(Color color)
   {
        this.color = color;
   }
   virtual void mouseClicked(MouseEvent mouseEvent, int x, int y)
   {
      PointFactory jtemp26;
      StatusFactory jtemp29;
      PointFactory jtemp30;
      StatusFactory jtemp31;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            GPoint mousePoint;
            
            
            jtemp26 = PointFactory_getInstance();
            mousePoint = jtemp26.createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y);
            if ((mouseEvent.getModifiers() & mouseEvent.BUTTON1_MASK) == mouseEvent.BUTTON1_MASK) {
                GPoint point;
                jtemp30 = PointFactory_getInstance();
                point = jtemp30.createXY(mousePoint.getX() / x, mousePoint.getY() / y);
                jtemp31 = StatusFactory_getInstance();
                jtemp31.setStatus(JR_concat(JR_ofString(JR_lit("Line Point Added: ")), JR_ofString(point.toString())));
                this.addPoint(point);
            } else if ((mouseEvent.getModifiers() & mouseEvent.BUTTON3_MASK) == mouseEvent.BUTTON3_MASK) {
                jtemp29 = StatusFactory_getInstance();
                jtemp29.setStatus(JR_lit("Line Point Removed"));
                this.removePoint();
            }
            this.currentMousePoint = mousePoint;
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("mouseMoved"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void mouseEntered(MouseEvent mouseEvent)
   {
   }
   virtual void mouseExited(MouseEvent mouseEvent)
   {
   }
   virtual void mousePressed(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
   }
   virtual void mouseReleased(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
   }
   virtual void mouseDragged(MouseEvent mouseEvent, int xPixelsPerCell, int yPixelsPerCell)
   {
   }
   virtual void mouseMoved(MouseEvent mouseEvent, int x, int y)
   {
      PointFactory jtemp32;
      PointFactory jtemp35;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            GPoint mousePoint;
            GPoint point;
            
            
            jtemp32 = PointFactory_getInstance();
            mousePoint = jtemp32.createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y);
            jtemp35 = PointFactory_getInstance();
            point = jtemp35.createXY(mousePoint.getX() / x, mousePoint.getY() / y);
            this.currentMousePoint = point;
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("mouseMoved"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void keyPressed(KeyEvent keyEvent)
   {
      StatusFactory jtemp36;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            int keyCode;
            keyCode = keyEvent.getKeyCode();
            if (keyCode == keyEvent.VK_ESCAPE) {
                jtemp36 = StatusFactory_getInstance();
                jtemp36.setStatus(JR_lit("Deactivated"));
                this.deactivate();
            } else if (keyCode == keyEvent.VK_UP) {
                this.translate(0, -1);
            } else if (keyCode == keyEvent.VK_DOWN) {
                this.translate(0, 1);
            } else if (keyCode == keyEvent.VK_LEFT) {
                this.translate(-1, 0);
            } else if (keyCode == keyEvent.VK_RIGHT) {
                this.translate(1, 0);
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual void keyReleased(KeyEvent keyEvent)
   {
   }
   virtual void keyTyped(KeyEvent keyEvent)
   {
   }
};

JString LinesGraphicItem_RECT;
JString LinesGraphicItem_ARC;
JString LinesGraphicItem_STRING;
JString LinesGraphicItem_CHAR;
JString LinesGraphicItem_IMAGE;
int LinesGraphicItem_item = 0;
JString LinesGraphicItem_NAME;

void LinesGraphicItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LinesGraphicItem_RECT = JR_lit("rect");
   
   LinesGraphicItem_ARC = JR_lit("arc");
   
   LinesGraphicItem_STRING = JR_lit("string");
   
   LinesGraphicItem_CHAR = JR_lit("char");
   
   LinesGraphicItem_IMAGE = JR_lit("image");
   
   LinesGraphicItem_NAME = JR_lit("Line Tool");
}

JString LinesGraphicItem_getStaticName()
{
        return (LinesGraphicItem_jclinit(), LinesGraphicItem_NAME);
}


