#!/system/bin/sh
exec >/tmp/touchinit.log 2>&1
echo "touchinit: start"
sleep 3
/vendor/bin/vts_app --update; echo "update rc=$?"
/vendor/bin/vts_app --addpanel; echo "addpanel rc=$?"
/vendor/bin/vts_app --property-set; echo "propset rc=$?"
echo "touchinit: done"
