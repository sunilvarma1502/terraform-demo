FROM jenkins

COPY --from=hashicorp/terraform:light /bin/terraform /bin/

ENTRYPOINT ["/bin/terraform"]