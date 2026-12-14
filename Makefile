site:
	@./bootstrap -q
	${MAKE} -C public site

clean:
	@./bootstrap -q
	${MAKE} -C public clean
